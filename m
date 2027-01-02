Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895668;
	b=Trzu+TjoEu5MGGuxp+mfPmLjaDB4wRJS7ZNZ4cadw0PpNXNi53nSjTYnbM+QGY0z6d5I
	 ZxPlslZiyf6l4Fj+fXOG71eREJ4Bfl2u9N2AtYpWwYi0KLakiFl4KviNvLkK/09CH2svK
	 XxYwGgnml+znvu+qc9vjI7lXS6sgTol49rkx+pRXaPAd2Dc76mGv5DoFqfA5T/ItDZQBm
	 QvH6izpGFNZA3mopCMoLHX17YAA3vyJupvLCzth2M1eNwrRhbSYQb/zeZkr/8/phCsMjc
	 CaM5liMbqRu+AYekJFuFXiW1/1MfrVB90myVnEoEbjf7CdR63dPzSBWJ7ibXsGngFVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895668;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RgkQ/6oXr7T+NXDaPomgQnoFsL19AmYEg0uoPx7LnH8=;
	b=Ug35ccPWEz8oVKPcQdMYPNEa9iiAevqw+i47nftcgjsAQIdK4WjqaBzsW66QdHlM6/Xz
	 G86X2VWHxe8dVIxuIhvxvqju04MdSYcEj6RH0a/zN0jpiIj1mGabPRcJ2RzFHGfBSzh5k
	 eZv52OqRLngYVaIVwqwwaHMk4E2gEuM66w9kPRHIkkr6jdZSoY/kKexBj49itTwcgS8CT
	 0yyiS090F41LteB+6XQA/HPPjICTCkPL5bxW9lMDUT8UDTnj3Uoi3RO1fbBC/YpBKS8td
	 Cn0QCNb3Y27NoT8MElGHU6+jemjdqBNl7oi3fEExY1iK3b9NYKIVsMI3sfMMnKoeTEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SGdsAEU9;
	arc=none smtp.remote-ip=95.215.58.216
Received: from out-216.mta1.migadu.com (out-216.mta1.migadu.com [95.215.58.216])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AECF606A31F
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 13:14:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AECF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SGdsAEU9
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=n+LVP6vJnR5oN94jfVhp7DPMu5l4NWCqtt/hIwLFVOk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798895665; v=1; x=1799500465;
 b=SGdsAEU97J2PlAQxrA+SIL9PGGc2FZLitlgRHqQx5ziBuLti52pF8hO/orm8zKcoZQxGOE5B
 RJaE2Ge6xuxv6CVpIYb3vYewzB8JUO7WuGMC1Sve57KJj72DuSknFYZ5WUqE7vxf6rnUudFv8FS
 WK77u0XGCynYNkdk458WR1Cc=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id c6b76e3f3d52d58b;
	Sat, 02 Jan 2027 13:14:25 +0000
X-Mizu-Trace-ID: c6b76e3f3d52d58b
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v7 4/9] ntfs: keep space for MFT growth during delayed allocation
Date: Sat,  2 Jan 2027 21:13:45 +0800
Message-ID: <20270102131350.4075350-5-baolin.liu@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102131350.4075350-1-baolin.liu@linux.dev>
References: <20270102131350.4075350-1-baolin.liu@linux.dev>
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Baolin Liu <liubaolin@kylinos.cn>

With delayed allocation, writeback may need MFT extent records and
attribute lists to describe the data it writes, and nothing is reserved
for them. Close to ENOSPC, writeback fails for writes that were already
acknowledged.

Keep 2% of the volume, capped at 4096 clusters, for that growth and
take it out of new data allocations and delayed allocation reservations.
An extent record or an attribute list may use it; growing the MFT for a
new file, O_TMPFILE included, may not. The reserve is not part of
f_bavail, for root as well.

A resident attribute that no longer fits in its MFT record fails with
-ENOSPC when no cluster is free, instead of being moved to an extent
record and growing the MFT out of the reserve. That includes an empty
attribute: making it non-resident needs no cluster for its value, so
the clusters of the new size, or one for a size that can be sparse, have
to be free.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 Documentation/filesystems/ntfs.rst | 20 +++++++++
 fs/ntfs/attrib.c                   | 65 +++++++++++++++++++++++++-----
 fs/ntfs/attrlist.c                 |  2 +-
 fs/ntfs/file.c                     |  3 +-
 fs/ntfs/lcnalloc.c                 | 26 +++++++-----
 fs/ntfs/lcnalloc.h                 | 16 +++++++-
 fs/ntfs/mft.c                      | 32 ++++++++++-----
 fs/ntfs/super.c                    | 18 +++++++--
 fs/ntfs/volume.h                   |  2 +
 9 files changed, 149 insertions(+), 35 deletions(-)

diff --git a/Documentation/filesystems/ntfs.rst b/Documentation/filesystems/ntfs.rst
index 6353011178..fd324f59ee 100644
--- a/Documentation/filesystems/ntfs.rst
+++ b/Documentation/filesystems/ntfs.rst
@@ -11,6 +11,7 @@ The Linux NTFS filesystem driver
    - Utilities support
    - Linux file attributes
    - Temporary files
+   - Space accounting
    - Supported mount options
 
 
@@ -78,6 +79,25 @@ Named stream ioctls cannot create or open streams on an unpublished
 temporary file. They can be used after the file has been linked.
 
 
+Space accounting
+================
+
+The driver keeps up to 2% of the volume, capped at 4096 clusters, available
+for growth of the MFT and attribute lists. These structures may need more
+space when delayed writes are converted into allocated extents. New file
+data allocations cannot use this reserve, including writes by root.
+MFT growth for a new file also leaves the reserve intact; growth needed
+for an extent record can use it. A resident attribute that no longer fits
+in its MFT record and finds no cluster fails with ``ENOSPC`` instead of
+moving into a new extent record. The fixed reserve does not guarantee
+space for every possible metadata update.
+
+``statfs(2)`` excludes delayed allocation reservations from ``f_bfree``
+and also excludes the metadata reserve from ``f_bavail``. The reserve is
+an allocation policy, not an on-disk allocation; it is independent of the
+placement preference controlled by ``mft_zone_multiplier``.
+
+
 Supported mount options
 =======================
 
diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 9f3f6e3519..dcada9dece 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -2048,20 +2048,25 @@ static int ntfs_attr_write_conversion(struct ntfs_volume *vol, struct folio *fol
  * ntfs_attr_make_non_resident() is called in the ->truncate call path(s).
  */
 static int __ntfs_attr_make_non_resident(struct ntfs_inode *ni, const u32 data_size,
-		bool nowait);
+		bool nowait, bool *volume_full);
 
 int ntfs_attr_make_non_resident(struct ntfs_inode *ni, const u32 data_size)
 {
-	return __ntfs_attr_make_non_resident(ni, data_size, false);
+	return __ntfs_attr_make_non_resident(ni, data_size, false, NULL);
 }
 
 /*
  * With @nowait the folio lock is only tried: a caller that holds mrec_lock
  * must not wait for a folio lock, the read path takes them the other way
  * round. Fails with -EAGAIN if the folio is locked.
+ *
+ * *@volume_full, when @volume_full is not NULL, is set when the conversion
+ * fails with -ENOSPC because no cluster could be allocated for the value.
+ * That -ENOSPC is otherwise indistinguishable from the one of a base MFT
+ * record that cannot hold the mapping pairs.
  */
 static int __ntfs_attr_make_non_resident(struct ntfs_inode *ni, const u32 data_size,
-		bool nowait)
+		bool nowait, bool *volume_full)
 {
 	s64 new_size;
 	struct inode *vi = VFS_I(ni);
@@ -2171,9 +2176,11 @@ static int __ntfs_attr_make_non_resident(struct ntfs_inode *ni, const u32 data_s
 		/* Start by allocating clusters to hold the attribute value. */
 		rl = ntfs_cluster_alloc(vol, 0,
 				ntfs_bytes_to_cluster(vol, new_size),
-				-1, DATA_ZONE, true, false, false);
+				-1, ntfs_attr_alloc_zone(ni), true, false, false);
 		if (IS_ERR(rl)) {
 			err = PTR_ERR(rl);
+			if (volume_full && err == -ENOSPC)
+				*volume_full = true;
 			ntfs_debug("Failed to allocate cluster%s, error code %i.",
 					str_plural(ntfs_bytes_to_cluster(vol, new_size)),
 					err);
@@ -4885,7 +4892,7 @@ static int ntfs_non_resident_attr_expand(struct ntfs_inode *ni, const s64 newsiz
 					ntfs_bytes_to_cluster(vol, ni->allocated_size),
 					first_free_vcn -
 					ntfs_bytes_to_cluster(vol, ni->allocated_size),
-					lcn_seek_from, DATA_ZONE, false,
+					lcn_seek_from, ntfs_attr_alloc_zone(ni), false,
 					ni->type == AT_ATTRIBUTE_LIST, false);
 			if (IS_ERR(rl)) {
 				ntfs_debug("Cluster allocation failed (%lld)",
@@ -4914,7 +4921,7 @@ static int ntfs_non_resident_attr_expand(struct ntfs_inode *ni, const s64 newsiz
 						first_free_vcn -
 						ntfs_bytes_to_cluster(vol,
 								ni->allocated_size),
-						lcn_seek_from, DATA_ZONE, false,
+						lcn_seek_from, ntfs_attr_alloc_zone(ni), false,
 						false, false);
 				if (IS_ERR(rl)) {
 					err = PTR_ERR(rl);
@@ -5075,6 +5082,7 @@ static int ntfs_resident_attr_resize(struct ntfs_inode *attr_ni, const s64 newsi
 	struct super_block *sb = vol->sb;
 	int err = -EIO;
 	struct ntfs_inode *base_ni, *ext_ni = NULL;
+	bool volume_full;
 
 attr_resize_again:
 	ntfs_debug("Inode 0x%llx attr 0x%x new size %lld\n",
@@ -5140,9 +5148,34 @@ static int ntfs_resident_attr_resize(struct ntfs_inode *attr_ni, const s64 newsi
 	}
 	/* There is not enough space in the mft record to perform the resize. */
 
+	/*
+	 * A zero-length value needs no cluster to be made non-resident, so
+	 * the conversion below cannot fail for lack of one.  When the base
+	 * record has no room for the non-resident header, the attribute ends
+	 * up in a new extent record instead, and growing the MFT for that
+	 * record comes out of the metadata reserve, which belongs to the
+	 * writes that were acknowledged before the space ran out.  Fail here
+	 * when no cluster is free for the value: the clusters of the new
+	 * size while it is small enough to stay resident, and one otherwise,
+	 * as a file of any size can be sparse.
+	 */
+	if (!le32_to_cpu(ctx->attr->data.resident.value_length) &&
+	    !ntfs_attr_can_be_non_resident(vol, attr_ni->type) &&
+	    attr_ni->type != AT_ATTRIBUTE_LIST) {
+		s64 clusters = newsize < vol->mft_record_size ?
+			DIV_ROUND_UP_ULL(newsize, vol->cluster_size) : 1;
+
+		if (ntfs_available_clusters_count(vol, clusters) != clusters) {
+			err = -ENOSPC;
+			goto put_err_out;
+		}
+	}
+
 	/* Make the attribute non-resident if possible. */
+	volume_full = false;
 	err = __ntfs_attr_make_non_resident(attr_ni,
-			le32_to_cpu(ctx->attr->data.resident.value_length), true);
+			le32_to_cpu(ctx->attr->data.resident.value_length), true,
+			&volume_full);
 	/*
 	 * A reader holding folio 0 waits for mrec_lock, which we hold. Do not
 	 * wait for it and do not look for room elsewhere either: the reader
@@ -5164,6 +5197,17 @@ static int ntfs_resident_attr_resize(struct ntfs_inode *attr_ni, const s64 newsi
 		/* Resize non-resident attribute */
 		return ntfs_non_resident_attr_expand(
 				attr_ni, newsize, prealloc_size, holes, NULL);
+	} else if (volume_full && attr_ni->type != AT_STANDARD_INFORMATION &&
+		   attr_ni->type != AT_ATTRIBUTE_LIST) {
+		/*
+		 * There is no cluster for the value.  Room elsewhere could
+		 * only keep the attribute resident in a new extent record,
+		 * and growing the MFT for that record would come out of the
+		 * metadata reserve, which belongs to the writes that were
+		 * acknowledged before the space ran out.  The attribute
+		 * list keeps its room below without a cluster.
+		 */
+		goto put_err_out;
 	} else if (err != -ENOSPC && err != -EPERM) {
 		ntfs_error(sb, "Failed to make attribute non-resident");
 		goto put_err_out;
@@ -5254,7 +5298,8 @@ static int ntfs_resident_attr_resize(struct ntfs_inode *attr_ni, const s64 newsi
 			continue;
 		}
 
-		err = __ntfs_attr_make_non_resident(NTFS_I(tvi), value_len, true);
+		err = __ntfs_attr_make_non_resident(NTFS_I(tvi), value_len, true,
+						    NULL);
 		if (err) {
 			iput(tvi);
 			if (err != -ENOSPC && err != -EPERM && err != -EAGAIN)
@@ -5635,8 +5680,8 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 		}
 	}
 
-	rlc = ntfs_cluster_alloc(vol, vcn, clu_count, lcn_seek_from, DATA_ZONE,
-			false, true, true);
+	rlc = ntfs_cluster_alloc(vol, vcn, clu_count, lcn_seek_from,
+				 ntfs_attr_alloc_zone(ni), false, true, true);
 	if (IS_ERR(rlc)) {
 		err = PTR_ERR(rlc);
 		goto out;
diff --git a/fs/ntfs/attrlist.c b/fs/ntfs/attrlist.c
index 7e7440c5f2..8a52343f0a 100644
--- a/fs/ntfs/attrlist.c
+++ b/fs/ntfs/attrlist.c
@@ -114,7 +114,7 @@ static int ntfs_attrlist_repack(struct inode *attr_vi,
 	}
 
 	/* A single run keeps the mapping pairs at the minimum size. */
-	new_rl = ntfs_cluster_alloc(vol, 0, nr_clusters, -1, DATA_ZONE,
+	new_rl = ntfs_cluster_alloc(vol, 0, nr_clusters, -1, METADATA_ZONE,
 				    true, true, false);
 	if (IS_ERR(new_rl)) {
 		err = PTR_ERR(new_rl);
diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 3f304f3d47..a2a5fe1779 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -1564,7 +1564,8 @@ static int ntfs_check_allocate_range(struct ntfs_inode *ni, loff_t offset,
 		need_space = end_vcn - start_vcn;
 	if (need_space > 0 &&
 	    need_space > (atomic64_read(&vol->free_clusters) -
-			  atomic64_read(&vol->dirty_clusters)))
+			  atomic64_read(&vol->dirty_clusters) -
+			  vol->mft_reserved_clusters))
 		return -ENOSPC;
 	return 0;
 }
diff --git a/fs/ntfs/lcnalloc.c b/fs/ntfs/lcnalloc.c
index fb2dc76577..1e58c13186 100644
--- a/fs/ntfs/lcnalloc.c
+++ b/fs/ntfs/lcnalloc.c
@@ -122,16 +122,18 @@ static s64 max_empty_bit_range(unsigned char *buf, int size)
  * @start_vcn:		vcn of the first allocated cluster
  * @count:		number of clusters to allocate
  * @start_lcn:		starting lcn at which to allocate the clusters or -1 if none
- * @zone:		zone from which to allocate (MFT_ZONE or DATA_ZONE)
+ * @zone:		allocation policy, optionally with NTFS_ALLOC_NORESERVE
  * @is_extension:	if true, the caller is extending an attribute
  * @is_contig:		if true, require contiguous allocation
- * @is_dealloc:		if true, the allocation is for deallocation purposes
+ * @is_dealloc:		if true, consume an existing delayed allocation reservation
  *
  * Allocate @count clusters preferably starting at cluster @start_lcn or at the
  * current allocator position if @start_lcn is -1, on the mounted ntfs volume
  * @vol. @zone is either DATA_ZONE for allocation of normal clusters or
  * MFT_ZONE for allocation of clusters for the master file table, i.e. the
- * $MFT/$DATA attribute.
+ * $MFT/$DATA attribute. METADATA_ZONE uses DATA_ZONE placement but may use
+ * the metadata reserve, as may MFT_ZONE, unless NTFS_ALLOC_NORESERVE is set.
+ * Neither may consume outstanding delayed allocation reservations.
  *
  * @start_vcn specifies the vcn of the first allocated cluster.  This makes
  * merging the resulting runlist with the old runlist easier.
@@ -182,7 +184,7 @@ static s64 max_empty_bit_range(unsigned char *buf, int size)
  */
 struct runlist_element *ntfs_cluster_alloc(struct ntfs_volume *vol, const s64 start_vcn,
 		const s64 count, const s64 start_lcn,
-		const int zone,
+		int zone,
 		const bool is_extension,
 		const bool is_contig,
 		const bool is_dealloc)
@@ -201,10 +203,13 @@ struct runlist_element *ntfs_cluster_alloc(struct ntfs_volume *vol, const s64 st
 	unsigned int memalloc_flags;
 	u8 has_guess, used_zone_pos;
 	pgoff_t index;
+	bool noreserve = zone & NTFS_ALLOC_NORESERVE;
 
-	ntfs_debug("Entering for start_vcn 0x%llx, count 0x%llx, start_lcn 0x%llx, zone %s_ZONE.",
-			start_vcn, count, start_lcn,
-			zone == MFT_ZONE ? "MFT" : "DATA");
+	zone &= ~NTFS_ALLOC_NORESERVE;
+	ntfs_debug("Entering for start_vcn 0x%llx, count 0x%llx, start_lcn 0x%llx, zone %s_ZONE, noreserve %d.",
+		   start_vcn, count, start_lcn,
+		   zone == MFT_ZONE ? "MFT" :
+		   zone == METADATA_ZONE ? "METADATA" : "DATA", noreserve);
 
 	lcnbmp_vi = vol->lcnbmp_ino;
 	if (start_vcn < 0 || start_lcn < LCN_HOLE ||
@@ -223,8 +228,11 @@ struct runlist_element *ntfs_cluster_alloc(struct ntfs_volume *vol, const s64 st
 
 	/* Take the lcnbmp lock for writing. */
 	down_write(&vol->lcnbmp_lock);
-	if (is_dealloc == false)
+	if (!is_dealloc) {
 		free_clusters -= atomic64_read(&vol->dirty_clusters);
+		if (zone == DATA_ZONE || noreserve)
+			free_clusters -= vol->mft_reserved_clusters;
+	}
 
 	if (free_clusters < count) {
 		err = -ENOSPC;
@@ -253,7 +261,7 @@ struct runlist_element *ntfs_cluster_alloc(struct ntfs_volume *vol, const s64 st
 	zone_start = start_lcn;
 
 	if (zone_start < 0) {
-		if (zone == DATA_ZONE)
+		if (zone != MFT_ZONE)
 			zone_start = vol->data1_zone_pos;
 		else
 			zone_start = vol->mft_zone_pos;
diff --git a/fs/ntfs/lcnalloc.h b/fs/ntfs/lcnalloc.h
index d9ac622e46..cc43ffad41 100644
--- a/fs/ntfs/lcnalloc.h
+++ b/fs/ntfs/lcnalloc.h
@@ -18,15 +18,29 @@
  * FIRST_ZONE		For sanity checking.
  * MFT_ZONE		Allocate from $MFT zone.
  * DATA_ZONE		Allocate from $DATA zone.
+ * METADATA_ZONE		Use $DATA placement, allowing the metadata reserve.
  * LAST_ZONE		For sanity checking.
  */
 enum {
 	FIRST_ZONE	= 0,
 	MFT_ZONE	= 0,
 	DATA_ZONE	= 1,
-	LAST_ZONE	= 1,
+	METADATA_ZONE	= 2,
+	LAST_ZONE	= 2,
 };
 
+/* Keep the placement policy, but do not consume the metadata reserve. */
+#define NTFS_ALLOC_NORESERVE	BIT(2)
+
+static inline int ntfs_attr_alloc_zone(const struct ntfs_inode *ni)
+{
+	if (ni->mft_no == FILE_MFT)
+		return ni->type == AT_DATA ? MFT_ZONE : METADATA_ZONE;
+	if (ni->type == AT_ATTRIBUTE_LIST)
+		return METADATA_ZONE;
+	return DATA_ZONE;
+}
+
 struct runlist_element *ntfs_cluster_alloc(struct ntfs_volume *vol,
 		const s64 start_vcn, const s64 count, const s64 start_lcn,
 		const int zone,
diff --git a/fs/ntfs/mft.c b/fs/ntfs/mft.c
index 2f281b7ece..3199990614 100644
--- a/fs/ntfs/mft.c
+++ b/fs/ntfs/mft.c
@@ -1319,6 +1319,7 @@ static int ntfs_mft_attr_extend(struct ntfs_inode *ni,
 /*
  * ntfs_mft_bitmap_extend_allocation_nolock - extend mft bitmap by a cluster
  * @vol:	volume on which to extend the mft bitmap attribute
+ * @use_reserve:	allow metadata reserve use for an extent record
  *
  * Extend the mft bitmap attribute on the ntfs volume @vol by one cluster.
  *
@@ -1333,7 +1334,8 @@ static int ntfs_mft_attr_extend(struct ntfs_inode *ni,
  *	    - This function takes vol->lcnbmp_lock for writing and releases it
  *	      before returning.
  */
-static int ntfs_mft_bitmap_extend_allocation_nolock(struct ntfs_volume *vol)
+static int ntfs_mft_bitmap_extend_allocation_nolock(struct ntfs_volume *vol,
+						    bool use_reserve)
 {
 	s64 lcn;
 	s64 ll;
@@ -1414,7 +1416,9 @@ static int ntfs_mft_bitmap_extend_allocation_nolock(struct ntfs_volume *vol)
 	 */
 	if (*b != 0xff && !(*b & tb) &&
 	    vol->lcn_empty_bits_per_page[ll >> PAGE_SHIFT] &&
-	    ntfs_available_clusters_count(vol, 1) > 0) {
+	    atomic64_read(&vol->free_clusters) >
+			atomic64_read(&vol->dirty_clusters) +
+			(use_reserve ? 0 : vol->mft_reserved_clusters)) {
 		/* Next cluster is free, allocate it. */
 		*b |= tb;
 		folio_mark_dirty(folio);
@@ -1436,8 +1440,10 @@ static int ntfs_mft_bitmap_extend_allocation_nolock(struct ntfs_volume *vol)
 		up_write(&vol->lcnbmp_lock);
 alloc_cluster:
 		/* Allocate a cluster from the DATA_ZONE. */
-		rl2 = ntfs_cluster_alloc(vol, rl[1].vcn, 1, lcn, DATA_ZONE,
-				true, false, false);
+		rl2 = ntfs_cluster_alloc(vol, rl[1].vcn, 1, lcn,
+					 METADATA_ZONE | (use_reserve ? 0 :
+					 NTFS_ALLOC_NORESERVE),
+					 true, false, false);
 		if (IS_ERR(rl2)) {
 			up_write(&mftbmp_ni->runlist.lock);
 			ntfs_error(vol->sb,
@@ -1774,6 +1780,7 @@ static int ntfs_mft_bitmap_extend_initialized_nolock(struct ntfs_volume *vol)
 /*
  * ntfs_mft_data_extend_allocation_nolock - extend mft data attribute
  * @vol:	volume on which to extend the mft data attribute
+ * @use_reserve:	allow metadata reserve use for an extent record
  *
  * Extend the mft data attribute on the ntfs volume @vol by 16 mft records
  * worth of clusters or if not enough space for this by two mft records worth
@@ -1791,7 +1798,8 @@ static int ntfs_mft_bitmap_extend_initialized_nolock(struct ntfs_volume *vol)
  *	    - This function calls functions which take vol->lcnbmp_lock for
  *	      writing and release it before returning.
  */
-static int ntfs_mft_data_extend_allocation_nolock(struct ntfs_volume *vol)
+static int ntfs_mft_data_extend_allocation_nolock(struct ntfs_volume *vol,
+						  bool use_reserve)
 {
 	s64 lcn;
 	s64 old_last_vcn;
@@ -1867,7 +1875,8 @@ static int ntfs_mft_data_extend_allocation_nolock(struct ntfs_volume *vol)
 
 	do {
 		alloc_rl = ntfs_cluster_alloc(vol, old_last_vcn, nr, lcn,
-				MFT_ZONE, true, false, false);
+				MFT_ZONE | (use_reserve ? 0 : NTFS_ALLOC_NORESERVE),
+				true, false, false);
 		if (!IS_ERR(alloc_rl))
 			break;
 		if (PTR_ERR(alloc_rl) != -ENOSPC || nr == min_nr) {
@@ -2506,9 +2515,10 @@ int ntfs_mft_record_alloc(struct ntfs_volume *vol, const int mode,
 	if (old_data_initialized + 8 > old_data_size) {
 		/* Need to extend bitmap by one more cluster. */
 		ntfs_debug("mftbmp: initialized_size + 8 > allocated_size.");
-		err = ntfs_mft_bitmap_extend_allocation_nolock(vol);
+		err = ntfs_mft_bitmap_extend_allocation_nolock(vol, base_ni);
 		if (err == -EAGAIN)
-			err = ntfs_mft_bitmap_extend_allocation_nolock(vol);
+			err = ntfs_mft_bitmap_extend_allocation_nolock(vol,
+								       base_ni);
 
 		if (unlikely(err)) {
 			if (!base_ni || base_ni->mft_no != FILE_MFT)
@@ -2591,9 +2601,11 @@ int ntfs_mft_record_alloc(struct ntfs_volume *vol, const int mode,
 				mft_ni->initialized_size);
 		while (ll > mft_ni->allocated_size) {
 			read_unlock_irqrestore(&mft_ni->size_lock, flags);
-			err = ntfs_mft_data_extend_allocation_nolock(vol);
+			err = ntfs_mft_data_extend_allocation_nolock(vol,
+								     base_ni);
 			if (err == -EAGAIN)
-				err = ntfs_mft_data_extend_allocation_nolock(vol);
+				err = ntfs_mft_data_extend_allocation_nolock(vol,
+									     base_ni);
 
 			if (unlikely(err)) {
 				ntfs_error(vol->sb, "Failed to extend mft data allocation.");
diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
index 6d861d1715..cdf5dd915e 100644
--- a/fs/ntfs/super.c
+++ b/fs/ntfs/super.c
@@ -14,6 +14,7 @@
 #include <linux/sched/mm.h>
 #include <linux/fs_context.h>
 #include <linux/fs_parser.h>
+#include <linux/math64.h>
 
 #include "sysctl.h"
 #include "logfile.h"
@@ -1108,6 +1109,16 @@ static void ntfs_setup_allocators(struct ntfs_volume *vol)
 {
 	s64 mft_zone_size, mft_lcn;
 
+	/*
+	 * Keep a bounded pool for the metadata needed to describe new runs.
+	 * Delayed allocation reserves data before its mapping pairs are built;
+	 * allowing data to consume all free clusters can strand those writes.
+	 * Like ext4's metadata reserve, use 2% of the volume, capped at 4096
+	 * clusters. This is separate from the MFT zone's placement preference.
+	 */
+	vol->mft_reserved_clusters = min_t(s64, div_s64(vol->nr_clusters, 50),
+					   4096);
+
 	ntfs_debug("vol->mft_zone_multiplier = 0x%x",
 			vol->mft_zone_multiplier);
 	/* Determine the size of the MFT zone. */
@@ -2516,7 +2527,7 @@ s64 ntfs_available_clusters_count(struct ntfs_volume *vol, s64 nr_clusters)
 		wait_event(vol->free_waitq, NVolFreeClusterKnown(vol));
 
 	free_clusters = atomic64_read(&vol->free_clusters) -
-		atomic64_read(&vol->dirty_clusters);
+		atomic64_read(&vol->dirty_clusters) - vol->mft_reserved_clusters;
 	if (free_clusters <= 0)
 		return -ENOSPC;
 	else if (free_clusters < nr_clusters)
@@ -2650,8 +2661,9 @@ static int ntfs_statfs(struct dentry *dentry, struct kstatfs *sfs)
 	if (size < 0LL)
 		size = 0LL;
 
-	/* Free blocks avail to non-superuser, same as above on NTFS. */
-	sfs->f_bavail = sfs->f_bfree = size;
+	sfs->f_bfree = size;
+	/* The metadata reserve is unavailable to file data, even for root. */
+	sfs->f_bavail = max_t(s64, size - vol->mft_reserved_clusters, 0);
 
 	/* Number of inodes in filesystem (at this point in time). */
 	read_lock_irqsave(&mft_ni->size_lock, flags);
diff --git a/fs/ntfs/volume.h b/fs/ntfs/volume.h
index d43d603891..f2b56af001 100644
--- a/fs/ntfs/volume.h
+++ b/fs/ntfs/volume.h
@@ -91,6 +91,7 @@
  * @bad_clusters: Number of clusters recorded in $BadClus:$Bad.
  * @free_mft_records: Track the free mft records.
  * @dirty_clusters: Number of clusters that are dirty.
+ * @mft_reserved_clusters: Space kept for MFT and attribute list growth.
  * @sparse_compression_unit: Size of compression/sparse unit in clusters.
  * @lcn_empty_bits_per_page: Number of empty bits per page in the LCN bitmap.
  * @precalc_work: Work structure for background pre-calculation tasks.
@@ -167,6 +168,7 @@ struct ntfs_volume {
 	atomic64_t free_clusters;
 	atomic64_t free_mft_records;
 	atomic64_t dirty_clusters;
+	s64 mft_reserved_clusters;
 	u8 sparse_compression_unit;
 	unsigned int *lcn_empty_bits_per_page;
 	struct work_struct precalc_work;
-- 
2.53.0

