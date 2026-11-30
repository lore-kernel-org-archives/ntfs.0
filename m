Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010601;
	b=CQoRepLwzeKhnUlkiPaurCQmU5Wf0H5XX/CMwnryoP7F+mfkI1ax9WiLI4L2co4lzWuj
	 vmNDZyrQgohAvpRKT9Cipeu0sQqYd2GmRYY5pkZnWDnodFyR0bJ6j8mFNu0hQfAeBjNHP
	 kSbceh5wNio53hOfZ92As5GiobmZerXI+vwTVvEqCmHrBgeN6yITLrkyflb1/q97x2jun
	 eqVSnR3HltsIZOXWAqRUMr/dvouMdeGBdDo8NdG0xyvTBhjDX3VNEhTVmLtr0Jy979SSi
	 Mtm4rvPGa7gTXaeJ6bDokXzF4fqSFi7fpM3yUm/KkgJzY40+9SQMtSC1XDo2lxD3P0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010601;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=ai32yeWGeDWN5BYrfPnFbXcp4w2idIETYz6NoK5Iw5w=;
	b=q/XivCik5yfJZqpIf+zfvDe24C3X4FO1Q/BHiDTkgnFGLeK2qlNIxgPw4bmE2/qCYKJn
	 bxoI4Q0MTcyzbn5TNKO+tZgl2lhwQBgAZi5SZSc0wxqhIj8HX+Qql9Hc1mBUiqRtGQkvd
	 g2nF3/9OzJdV8d2veGzM3e0fA54wFid9xCDSV0vjxNbLUqqCnZxvnfLCHeQQZ4UjLcxtc
	 vIWkdF68lp1B2W+FEP7up/N2HsNMfhFMcuy8L9D23Xrf1S1+Wmgi35OqHUNMw0fbGFCmv
	 Ja8axdOMfIBlvecAWV1voGhAEHnWLbacfoO9mniYQh4LcduiG2vLaR0A1IAQHupkpww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NjbDeejn;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6765606A31C
	for <ntfs@lists.linux.dev>; Mon, 30 Nov 2026 03:50:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6765606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NjbDeejn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=ai32yeWGeDWN5BYrfPnFbXcp4w2idIETYz6NoK5Iw5w=;
	b=NjbDeejnqL3oD3eEQwseXM6x1MakNgpdbPXQKQxqibZLmWhUq9+03dj8Shqtyo
	WQalzJRAYAaIPa17jiZH+LQwdtfh5E+DZuq7hxew+VzjbOm9PopfFg55/llf0Whm
	i7ZCn/9i6WbFGoDox4MIoQTF/amkEG5U7U5gTn9ljT5zk=
Received: from [IPV6:2409:8900:6ae:3295:bdf5:7149:7d26:d2ca] (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgA3eHFV8gxrQzwmIA--.43872S2;
	Mon, 30 Nov 2026 11:49:42 +0800 (CST)
Message-ID: <a050a712-f8ab-4932-bb69-7b311b0e0d61@163.com>
Date: Mon, 30 Nov 2026 11:49:41 +0800
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 4/6] ntfs: update the in-memory sizes under the size
 lock
To: Hongling Zeng <zenghongling@kylinos.cn>, linkinjeon@kernel.org,
 hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev, linux-kernel@vger.kernel.org,
 Baolin Liu <liubaolin@kylinos.cn>
References: <20261130030708.59798-1-zenghongling@kylinos.cn>
 <20261130030708.59798-5-zenghongling@kylinos.cn>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261130030708.59798-5-zenghongling@kylinos.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PCgvCgA3eHFV8gxrQzwmIA--.43872S2
X-Coremail-Antispam: 1Uf129KBjvAXoWfGF1DCF4kXF43Jr4kWryDJrb_yoW8WF4kXo
	WfAFWa9w4kWFyYy3yv9w4DXryDu3yDK3y5JFZ8ZrsrCFnYgw4jk347Ww1rWr4fC345Kr1j
	gF1ftFWkCF17tFyxn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxU2KZXUUUUU
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6havemsM8lb0JQAA37



在 2026/11/30 11:07, Hongling Zeng 写道:
> The runtime mutation paths update data_size, initialized_size and
> allocated_size without size_lock, racing with the readers that use
> the lock to obtain a coherent snapshot.
> 
> Protect the shrink and expand tails, make-resident and resident-resize
> paths, insert/collapse range, KEEP_SIZE rollback, internal initialized
> size updates, preallocation trimming, the index root reparent, and
> the compressed size recalculation. Group assignments that form one
> logical size-state update into the same critical section where
> possible.
> 
> The inode load, creation, and eviction paths are unchanged because the
> inode is not concurrently visible there. Existing inode and MFT locks
> serialize writers; size_lock synchronizes publication of the resulting
> state to readers.
> 
> All affected mutation paths are already serialized against one another by
> the inode lock or the relevant MFT record lock; size_lock is added only to
> synchronize publication to readers.
> 
> LOCKING PROTOCOL:
> - size_lock protects: data_size, initialized_size, allocated_size,
>    itype.compressed.size (allocated size for compressed files)
> - itype.compressed.block_size, block_size_bits, block_clusters are NOT
>    protected by size_lock (reader and writer access patterns confirmed)
> 
> Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
> Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
> ---
>   fs/ntfs/attrib.c | 48 +++++++++++++++++++++++++++++++++++++++++++-----
>   fs/ntfs/file.c   |  3 +++
>   fs/ntfs/index.c  |  5 +++++
>   fs/ntfs/inode.c  | 42 ++++++++++++++++++++++++++++++------------
>   4 files changed, 81 insertions(+), 17 deletions(-)
> 
> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 6ee6b6bcac1d..081ce3e829f2 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -2436,6 +2436,7 @@ int ntfs_attr_set_initialized_size(struct ntfs_inode *ni, loff_t new_size)
>   	struct ntfs_attr_search_ctx *ctx;
>   	struct ntfs_inode *base_ni = ntfs_base_inode(ni);
>   	int err = 0;
> +	unsigned long flags;
>   
>   	if (!NInoNonResident(ni))
>   		return -EINVAL;
> @@ -2450,7 +2451,9 @@ int ntfs_attr_set_initialized_size(struct ntfs_inode *ni, loff_t new_size)
>   		goto out_ctx;
>   
>   	ctx->attr->data.non_resident.initialized_size = cpu_to_le64(new_size);
> +	write_lock_irqsave(&ni->size_lock, flags);
>   	ni->initialized_size = new_size;
> +	write_unlock_irqrestore(&ni->size_lock, flags);
>   	mark_mft_record_dirty(ctx->ntfs_ino);
>   out_ctx:
>   	ntfs_attr_put_search_ctx(ctx);
> @@ -3729,6 +3732,7 @@ static int ntfs_attr_update_meta(struct attr_record *a, struct ntfs_inode *ni,
>   		struct ntfs_inode *locked_ni, bool defer_attrlist)
>   {
>   	int sparse, err = 0;
> +	unsigned long flags;
>   	struct ntfs_inode *base_ni;
>   	struct super_block *sb = ni->vol->sb;
>   
> @@ -3834,7 +3838,9 @@ static int ntfs_attr_update_meta(struct attr_record *a, struct ntfs_inode *ni,
>   			goto out;
>   		}
>   
> +		write_lock_irqsave(&ni->size_lock, flags);
>   		ni->itype.compressed.size = new_compr_size;
> +		write_unlock_irqrestore(&ni->size_lock, flags);
>   		a->data.non_resident.compressed_size = cpu_to_le64(new_compr_size);
>   	}
>   
> @@ -4271,6 +4277,7 @@ static int ntfs_attr_make_resident(struct ntfs_inode *ni, struct ntfs_attr_searc
>   	struct attr_record *a = ctx->attr;
>   	int name_ofs, val_ofs, err;
>   	s64 arec_size, freed;
> +	unsigned long flags;
>   
>   	ntfs_debug("Entering for inode 0x%llx, attr 0x%x.\n",
>   			(unsigned long long)ni->mft_no, ni->type);
> @@ -4376,8 +4383,10 @@ static int ntfs_attr_make_resident(struct ntfs_inode *ni, struct ntfs_attr_searc
>   	ni->flags &= ~FILE_ATTR_SPARSE_FILE;
>   	NInoClearEncrypted(ni);
>   	ni->flags &= ~FILE_ATTR_ENCRYPTED;
> +	write_lock_irqsave(&ni->size_lock, flags);
>   	ni->initialized_size = ni->data_size;
>   	ni->allocated_size = ni->itype.compressed.size = (ni->data_size + 7) & ~7;
> +	write_unlock_irqrestore(&ni->size_lock, flags);
>   	ni->itype.compressed.block_size = 0;
>   	ni->itype.compressed.block_size_bits = ni->itype.compressed.block_clusters = 0;
>   	return 0;
> @@ -4401,6 +4410,8 @@ static int ntfs_non_resident_attr_shrink(struct ntfs_inode *ni,
>   	s64 first_free_vcn;
>   	s64 nr_freed_clusters;
>   	int err;
> +	unsigned long flags;
> +	bool update_initialized;
>   	struct ntfs_inode *base_ni;
>   	bool runlist_locked = locked_ni == ni;
>   
> @@ -4493,12 +4504,16 @@ static int ntfs_non_resident_attr_shrink(struct ntfs_inode *ni,
>   		}
>   
>   		/* Prepare to mapping pairs update. */
> +		write_lock_irqsave(&ni->size_lock, flags);
>   		ni->allocated_size = ntfs_cluster_to_bytes(vol, first_free_vcn);
> +		write_unlock_irqrestore(&ni->size_lock, flags);
>   
>   		if (NInoSparse(ni) || NInoCompressed(ni)) {
>   			if (nr_freed_clusters) {
> +				write_lock_irqsave(&ni->size_lock, flags);
>   				ni->itype.compressed.size -=
>   					ntfs_cluster_to_bytes(vol, nr_freed_clusters);
> +				write_unlock_irqrestore(&ni->size_lock, flags);
>   				VFS_I(base_ni)->i_blocks = ni->itype.compressed.size >> 9;
>   			}
>   		} else
> @@ -4531,12 +4546,15 @@ static int ntfs_non_resident_attr_shrink(struct ntfs_inode *ni,
>   	}
>   
>   	/* Update data and initialized size. */
> +	write_lock_irqsave(&ni->size_lock, flags);
>   	ni->data_size = newsize;
> -	ctx->attr->data.non_resident.data_size = cpu_to_le64(newsize);
> -	if (newsize < ni->initialized_size) {
> +	update_initialized = newsize < ni->initialized_size;
> +	if (update_initialized)
>   		ni->initialized_size = newsize;
> +	write_unlock_irqrestore(&ni->size_lock, flags);
> +	ctx->attr->data.non_resident.data_size = cpu_to_le64(newsize);
> +	if (update_initialized)
>   		ctx->attr->data.non_resident.initialized_size = cpu_to_le64(newsize);
> -	}
>   
>   	/*
>   	 * Drop any page-cache folios that now lie beyond the shrunk
> @@ -4808,7 +4826,9 @@ static int ntfs_non_resident_attr_expand(struct ntfs_inode *ni, const s64 newsiz
>   		}
>   
>   		/* Prepare to mapping pairs update. */
> +		write_lock_irqsave(&ni->size_lock, flags);
>   		ni->allocated_size = ntfs_cluster_to_bytes(vol, first_free_vcn);
> +		write_unlock_irqrestore(&ni->size_lock, flags);
>   		if (ni->type == AT_ATTRIBUTE_LIST && !runlist_locked) {
>   			/*
>   			 * Making room for the list's mapping pairs can resize
> @@ -4854,7 +4874,9 @@ static int ntfs_non_resident_attr_expand(struct ntfs_inode *ni, const s64 newsiz
>   	}
>   
>   	/* Update data size. */
> +	write_lock_irqsave(&ni->size_lock, flags);
>   	ni->data_size = newsize;
> +	write_unlock_irqrestore(&ni->size_lock, flags);
>   	ctx->attr->data.non_resident.data_size = cpu_to_le64(newsize);
>   	/* Update data size in the index. */
>   	if (ni->type == AT_DATA && ni->name == AT_UNNAMED)
> @@ -4900,7 +4922,9 @@ static int ntfs_non_resident_attr_expand(struct ntfs_inode *ni, const s64 newsiz
>   			ntfs_error(sb, "Failed to restore old mapping pairs");
>   
>   		if (NInoSparse(ni) || NInoCompressed(ni)) {
> -			ni->itype.compressed.size =  org_compressed_size;
> +			write_lock_irqsave(&ni->size_lock, flags);
> +			ni->itype.compressed.size = org_compressed_size;
> +			write_unlock_irqrestore(&ni->size_lock, flags);
>   			VFS_I(base_ni)->i_blocks = ni->itype.compressed.size >> 9;
>   		} else
>   			VFS_I(base_ni)->i_blocks = ni->allocated_size >> 9;
> @@ -4936,6 +4960,7 @@ static int ntfs_resident_attr_resize(struct ntfs_inode *attr_ni, const s64 newsi
>   	struct ntfs_volume *vol = attr_ni->vol;
>   	struct super_block *sb = vol->sb;
>   	int err = -EIO;
> +	unsigned long flags;
>   	struct ntfs_inode *base_ni, *ext_ni = NULL;
>   
>   attr_resize_again:
> @@ -4984,10 +5009,12 @@ static int ntfs_resident_attr_resize(struct ntfs_inode *attr_ni, const s64 newsi
>   					newsize);
>   		if (!err) {
>   			/* Update attribute size everywhere. */
> +			write_lock_irqsave(&attr_ni->size_lock, flags);
>   			attr_ni->data_size = attr_ni->initialized_size = newsize;
>   			attr_ni->allocated_size = (newsize + 7) & ~7;
>   			if (NInoCompressed(attr_ni) || NInoSparse(attr_ni))
>   				attr_ni->itype.compressed.size = attr_ni->allocated_size;
> +			write_unlock_irqrestore(&attr_ni->size_lock, flags);
>   			if (attr_ni->type == AT_DATA && attr_ni->name == AT_UNNAMED)
>   				NInoSetFileNameDirty(attr_ni);
>   			goto resize_done;
> @@ -5789,6 +5816,7 @@ int ntfs_non_resident_attr_insert_range(struct ntfs_inode *ni, s64 start_vcn, s6
>   	struct ntfs_attr_search_ctx *ctx;
>   	int ret;
>   	size_t new_rl_count;
> +	unsigned long flags;
>   
>   	if (ni->type != AT_DATA)
>   		return -EOPNOTSUPP;
> @@ -5830,10 +5858,12 @@ int ntfs_non_resident_attr_insert_range(struct ntfs_inode *ni, s64 start_vcn, s6
>   	ni->runlist.rl =  rl;
>   	ni->runlist.count = new_rl_count;
>   
> +	write_lock_irqsave(&ni->size_lock, flags);
>   	ni->allocated_size += ntfs_cluster_to_bytes(vol, len);
>   	ni->data_size += ntfs_cluster_to_bytes(vol, len);
>   	if (ntfs_cluster_to_bytes(vol, start_vcn) < ni->initialized_size)
>   		ni->initialized_size += ntfs_cluster_to_bytes(vol, len);
> +	write_unlock_irqrestore(&ni->size_lock, flags);
>   	ret = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
>   	up_write(&ni->runlist.lock);
>   	if (ret)
> @@ -5871,6 +5901,8 @@ int ntfs_non_resident_attr_collapse_range(struct ntfs_inode *ni, s64 start_vcn,
>   	int dst_cnt;
>   	int ret;
>   	size_t new_rl_cnt;
> +	unsigned long flags;
> +	s64 allocated_size;
>   
>   	if (ni->type != AT_DATA)
>   		return -EOPNOTSUPP;
> @@ -5904,6 +5936,7 @@ int ntfs_non_resident_attr_collapse_range(struct ntfs_inode *ni, s64 start_vcn,
>   	ni->runlist.rl = rl;
>   	ni->runlist.count = new_rl_cnt;
>   
> +	write_lock_irqsave(&ni->size_lock, flags);
>   	ni->allocated_size -= ntfs_cluster_to_bytes(vol, len);
>   	if (ni->data_size > ntfs_cluster_to_bytes(vol, start_vcn)) {
>   		if (ni->data_size > ntfs_cluster_to_bytes(vol, (start_vcn + len)))
> @@ -5918,8 +5951,10 @@ int ntfs_non_resident_attr_collapse_range(struct ntfs_inode *ni, s64 start_vcn,
>   		else
>   			ni->initialized_size = ntfs_cluster_to_bytes(vol, start_vcn);
>   	}
> +	allocated_size = ni->allocated_size;
> +	write_unlock_irqrestore(&ni->size_lock, flags);
>   
> -	if (ni->allocated_size > 0) {
> +	if (allocated_size > 0) {
>   		ret = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
>   		if (ret) {
>   			up_write(&ni->runlist.lock);
> @@ -6029,6 +6064,7 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
>   	int err = 0;
>   	struct runlist_element *rl;
>   	bool balloc;
> +	unsigned long flags;
>   
>   	if (ni->type != AT_DATA)
>   		return -EINVAL;
> @@ -6076,7 +6112,9 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
>   				err = -EIO;
>   				goto out_unmap;
>   			}
> +			write_lock_irqsave(&ni->size_lock, flags);
>   			ni->data_size = old_data_size;
> +			write_unlock_irqrestore(&ni->size_lock, flags);
>   			i_size_write(VFS_I(ni), old_data_size);
>   			if (NInoNonResident(ni))
>   				ctx->attr->data.non_resident.data_size =
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 612498b45fbb..956aad92cc72 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -93,6 +93,7 @@ static int ntfs_trim_prealloc(struct inode *vi)
>   	s64 vcn_ds, vcn_tr;
>   	ssize_t rc;
>   	int err = 0;
> +	unsigned long flags;
>   
>   	inode_lock(vi);
>   	mutex_lock(&mrec_ni->mrec_lock);
> @@ -119,7 +120,9 @@ static int ntfs_trim_prealloc(struct inode *vi)
>   			ni->runlist.rl = NULL;
>   			ntfs_error(vol->sb, "Preallocated block rollback failed");
>   		} else {
> +			write_lock_irqsave(&ni->size_lock, flags);
>   			ni->allocated_size = ntfs_cluster_to_bytes(vol, vcn_tr);
> +			write_unlock_irqrestore(&ni->size_lock, flags);
>   			err = ntfs_attr_update_mapping_pairs_locked(
>   					ni, 0, ni);
>   			if (err)
> diff --git a/fs/ntfs/index.c b/fs/ntfs/index.c
> index f80cd42ed0d1..39e669b390e9 100644
> --- a/fs/ntfs/index.c
> +++ b/fs/ntfs/index.c
> @@ -1376,6 +1376,7 @@ static int ntfs_ir_reparent(struct ntfs_index_context *icx)
>   	u32 old_value_length;
>   	int ix_root_size;
>   	int ret = 0;
> +	unsigned long flags;
>   
>   	ntfs_debug("Entering\n");
>   
> @@ -1431,9 +1432,11 @@ static int ntfs_ir_reparent(struct ntfs_index_context *icx)
>   		if (ret)
>   			goto resize_failed;
>   
> +		write_lock_irqsave(&icx->idx_ni->size_lock, flags);
>   		icx->idx_ni->data_size = ix_root_size;
>   		icx->idx_ni->initialized_size = ix_root_size;
>   		icx->idx_ni->allocated_size = (ix_root_size + 7) & ~7;
> +		write_unlock_irqrestore(&icx->idx_ni->size_lock, flags);
>   		i_size_write(VFS_I(icx->idx_ni), ix_root_size);
>   	}
>   
> @@ -1453,9 +1456,11 @@ static int ntfs_ir_reparent(struct ntfs_index_context *icx)
>   		if (ret)
>   			goto resize_failed;
>   
> +		write_lock_irqsave(&icx->idx_ni->size_lock, flags);
>   		icx->idx_ni->data_size = ix_root_size;
>   		icx->idx_ni->initialized_size = ix_root_size;
>   		icx->idx_ni->allocated_size = (ix_root_size + 7) & ~7;
> +		write_unlock_irqrestore(&icx->idx_ni->size_lock, flags);
>   		i_size_write(VFS_I(icx->idx_ni), ix_root_size);
>   	}
>   	ntfs_ie_set_vcn(ie, new_ib_vcn);
> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index 1fd3e5a72076..8bf504147517 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c
> @@ -3856,18 +3856,22 @@ static inline int ntfs_enlarge_attribute(struct inode *vi, s64 pos, s64 count,
>   	struct super_block *sb = vi->i_sb;
>   	unsigned long flags;
>   	s64 old_data_size;
> +	s64 new_initialized_size = pos + count;
> +	s64 initialized_size;
> +	s64 data_size;
>   	int ret;
>   
>   	/*
> -	 * Snapshot the old data_size under size_lock: it is the rollback
> -	 * target, the other sizes are updated by ntfs_attr_truncate()
> -	 * itself
> +	 * Snapshot the old sizes under size_lock: data_size is the
> +	 * rollback target, initialized_size is compared below, the other
> +	 * sizes are updated by ntfs_attr_truncate() itself
>   	 */
>   	read_lock_irqsave(&ni->size_lock, flags);
>   	old_data_size = ni->data_size;
> +	initialized_size = ni->initialized_size;
>   	read_unlock_irqrestore(&ni->size_lock, flags);
>   
> -	if (pos + count <= ni->initialized_size)
> +	if (new_initialized_size <= initialized_size)
>   		return 0;
>   
>   	if (NInoEncrypted(ni) && NInoNonResident(ni))
> @@ -3876,7 +3880,7 @@ static inline int ntfs_enlarge_attribute(struct inode *vi, s64 pos, s64 count,
>   	if (NInoCompressed(ni))
>   		return -EOPNOTSUPP;
>   
> -	if (pos + count > old_data_size) {
> +	if (new_initialized_size > old_data_size) {
>   		ret = ntfs_attr_truncate(ni, pos + count);
>   		if (ret) {
>   			ntfs_debug("Failed to truncate attribute");
> @@ -3942,25 +3946,39 @@ static inline int ntfs_enlarge_attribute(struct inode *vi, s64 pos, s64 count,
>   		}
>   	}
>   
> +	/* ntfs_attr_truncate() may have updated data_size, re-read it */
> +	read_lock_irqsave(&ni->size_lock, flags);
> +	data_size = ni->data_size;
> +	read_unlock_irqrestore(&ni->size_lock, flags);
> +
>   	if (!NInoNonResident(ni)) {
> -		if (likely(i_size_read(vi) < ni->data_size))
> -			i_size_write(vi, ni->data_size);
> +		if (likely(i_size_read(vi) < data_size))
> +			i_size_write(vi, data_size);
>   		return 0;
>   	}
>   
>   	/* Named streams initialize gaps after dropping the MFT record lock. */
>   	if (ntfs_inode_is_named_stream(ni)) {
> -		if (i_size_read(vi) < ni->data_size)
> -			i_size_write(vi, ni->data_size);
> +		if (i_size_read(vi) < data_size)
> +			i_size_write(vi, data_size);
>   		return 0;
>   	}
>   
> -	if (pos + count > ni->initialized_size) {
> +	/* Re-read to avoid race after possible truncate */
> +	read_lock_irqsave(&ni->size_lock, flags);
> +	initialized_size = ni->initialized_size;
> +	read_unlock_irqrestore(&ni->size_lock, flags);
> +
> +	if (new_initialized_size > initialized_size) {
>   		ctx->attr->data.non_resident.initialized_size = cpu_to_le64(pos + count);
>   		mark_mft_record_dirty(ctx->ntfs_ino);
> +
> +		write_lock_irqsave(&ni->size_lock, flags);
>   		ni->initialized_size = pos + count;
> -		if (i_size_read(vi) < ni->initialized_size)
> -			i_size_write(vi, ni->initialized_size);
> +		write_unlock_irqrestore(&ni->size_lock, flags);
> +
> +		if (i_size_read(vi) < new_initialized_size)
> +			i_size_write(vi, new_initialized_size);
>   	}
>   	return 0;
>   }

Looks good to me.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>

