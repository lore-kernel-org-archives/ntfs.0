Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798011098;
	b=EmsMBH1RxmhvOX+bZuzZxAvOzCmHFVYa+7Ivfk6uHGxDyfhd4euzaUKYWlWU7zZEfkAT
	 4+5fQD94GlTcBRfJFsTA+kg3zi/2DsIvMozONchd/QDpN9N4klPpmzS7ue128mLe20nJU
	 2ZEf+zoY+XKXrxcv4x9A58VyxZ/BoX9cMog6QN0Bmln6N3WX/lgfrnOXCdTKKqrZcLfTM
	 k6qxZ428tCTGryCKhFM4InmDapoTQQLJlxm/G7PQsdM7o+VwuoUMkEeSj4N6TcgTl5bxz
	 OuPh8YwGzc5FCNyyrTbTTdEGsV2o3X4rA73PJfaO1YvYZ02Tf5OvdymXclOJHmUHBnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798011098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dPP5xNcSbJYTInqAb8todYGr7YFzBN+iy6z+yOvAXLk=;
	b=aet8nFvxojHtXlqqySAdnT/i51tgVXRUg8fMIX7agJHgRGGvEvaIltc6Q3CBXSkTF3iE
	 awHFACx5l4s1izcR0WgZNwWhFKcE5zKEAiUVhoa8BrqepHV2H0qg/A9rJzZ7lr7e1ovq6
	 VeJg/LbP6WwKI6koBPD70b/L23U1UdFBkZg/N/T9TM9jYwenz8T6q7ffYOUJPQsFO66ty
	 rPEe7GmEeE9tAT1v1vpKNG5DVR+EL7RFp/5DYqmznycm1Q1RYs22GL8eaaTO0JXU86DLG
	 6uSvvood/lrluAKsWnaHbyeMhdzTCv748fjTMfucZnJGOI5pdiLRgaU57R8G4KYhDeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IDqYfFmq;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6ED6606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 07:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6ED6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IDqYfFmq
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-924a08243a5so9346336d6.1
        for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 23:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798011097; x=1798615897; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dPP5xNcSbJYTInqAb8todYGr7YFzBN+iy6z+yOvAXLk=;
        b=IDqYfFmq/ZvVBdOXeaJXN0K1orJyIEJxguKWaD7fpO+EC75xVrGuJ2B+gGvKW3Dlzl
         GbmFVinZ89kFMoO5D2+7PLES5GEAuRP7e4pnue8vLHDPt4KuaTVTleSaglpgOX1ZNZm3
         LPnuFvJ8j4qmneT+74+HlsLOhjX7WFbXJLA36OsM9JBl41j9cqluLVMeFJUqmQ3ORmdy
         Wyp6UJ7c5IMYBMe1+5SRy9ujSnBhyFJN5zTkHuT6a+6QDen1dDK6yxUeSltFsERulmW1
         kJwazP4QM8LVjwemGxEE2E4o2s8oabsZUQsNLDfcqkTGufjPyOzc5JruXgRvVg36ujN3
         ZsUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798011097; x=1798615897;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dPP5xNcSbJYTInqAb8todYGr7YFzBN+iy6z+yOvAXLk=;
        b=cWdbkcxuPVnfYQZqlvCHB1ypE5aGhUsDyJoUJyHEfBKw3BXPBJaChvxOZOBeF7E0VV
         XVYRF3vMz+7HkIVmN3CopEszgKaweRJ/bUysvUTbw9Kc8UwBSCZ+qv1w5nfWDUf+ukQC
         KRbnUD1VLeMmEkeHNEcmPz2dA8Pw0HYcRCtdDNlpxUVn8gFlxKCFE6uKxUoZPesawqq3
         bHmyBgi8Gpz0IwhfwC4+dq9Vei86hTnTwikRMuVM9W6lGiUNFVi0bct4KzimlvxKbhUo
         AGtCn4QJzRn2NfXfnwALO1BYga4JaE5ha37cLeOi4I+QGNjqBJbCV54T5sRVRys5s8So
         b7HA==
X-Forwarded-Encrypted: i=1; AL+hErEkReOfzHMgX544VRcRsotiFw5RWnX99sP/whkjQ1gAeAnZvemDxeLzR4B17nuU5rovKG1H@lists.linux.dev
X-Gm-Message-State: AB4q+uF4IlFffkL3qGhj4BQl2YsZ82Kgm5LWHo13HoBn4+JsQfFemfrj
	5cxhsRTwukhNgVZjS+j5Mymh9K8Y+QD4N6jqNlwYvpXD5SeGrXJBTaox
X-Gm-Gg: AZFdTZfbQlYoHHii9I2dgjsnXHUvJaP236pnI2wmtOyUiAepNNTq0D5k4nW5TwhaTI0
	RrQEhnKCUfgHTG0mUk8Ji9Gu1uoHxJ2IzRS0BmsT8C0tBqMpqqJFMtdXDmN3rJsXqVLetYV83Uo
	WdBShu12HHmXSDESPRoUdrJp8XXgy1lVocTkW6d9tFRkIt7L4sNmMJL5tcv0LeAAEY0yC1d0H6B
	dICmG4ZMvP1V63nV90yKG01Oxz6Xx9GCIK8w3N55PYMQEnX43E2rlS04hBB59Rhi6kHML63/Cz3
	uVPrD2TXAVb3GKICar/SCHZFz5Q6omyQktk4FzSrIMQNcEZZcTTMGWcLRi7xy6g8qYLobV0SZVv
	sx1gnxxvk/QcgoAiShZy/2uFlioQIoqD8scyFaL1n5YT/u+3YYdDZN7ts6wsXy9HthFSEu77JoA
	e08vwh95D/YmQbfBmdO2/8kSVo8+T15IlMGlJIlEbrMuiKCtatBYupeSeI7vgGCEyj+ifqe5Ky0
	ziD6yxs1NM88axukfQgUX+GmdM+VrdcrJM5kKVp7W1o/2fZ7KoiTEvogGG6Cy5GIXgK1UZ4l7Ri
	XVTC79NJgDNRAnjjLQ8DxMe/e4rpq6Bkh06SJXDtos0e4y7QY/Dw04IwZlsUcz9TML1y9e6VwtV
	KMxzY37HDxTwwrzYDEQGEF86a9kLUz2mwcrRPE7XJormSQC1WgzO4R+jW4q0gQfrh0WfsIx7Pig
	==
X-Received: by 2002:ad4:5d48:0:b0:921:2ea7:e42e with SMTP id 6a1803df08f44-9249fe7ee70mr88706516d6.41.1798011096574;
        Tue, 22 Dec 2026 23:31:36 -0800 (PST)
Received: from battlestation.localdomain ([65.254.2.140])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef2ff66sm99381836d6.32.2026.12.22.23.31.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:31:36 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	ntfs@lists.linux.dev
Subject: [PATCH] ntfs: accept old mapping pairs in an attribute that ntfs3 emptied
Date: Wed, 23 Dec 2026 02:31:33 -0500
Message-ID: <20261223073133.3473628-1-rich.varone271@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Writing to an empty file and extending it with truncate() can both fail
with EIO, if ntfs3 made the file empty. The kernel log then has "Corrupt
mapping pairs array in non-resident attribute.". Reading such a file
works, and so does deleting it. Deleting a named stream that ntfs3 made
empty fails with EIO too.

When ntfs3 truncates a non-resident file to zero, it sets highest_vcn to
-1 and all sizes to zero, but leaves the old mapping pairs in the
attribute. It ignores them when it extends the file again.
ntfs_mapping_pairs_decompress() accepts a highest_vcn of -1 only if the
mapping pairs are empty too. Otherwise it decodes the old ones, finds more
clusters than highest_vcn allows, and fails.

Treat the first extent of an attribute as empty if its highest_vcn is -1
and its allocated, data and initialized sizes are all zero, and do not
decode its mapping pairs. Their clusters are free and can belong to other
files by now, so they must not get into the runlist. The mapping pairs are
written anew when the attribute gets clusters again. If any of these sizes
is not zero, the mapping pairs are still decoded, and fail as before if
they do not match highest_vcn.

Windows 11 (build 26300) does not accept such a file either: opening it
hangs, deleting it fails because the file is corrupted, and chkdsk /f
deletes the attribute. ntfsck from the ntfsprogs-plus git tree reports it
as "Empty $DATA still encodes cluster runs" and can repair it. This check
is not in a release yet.

ntfs should still accept it. The attribute is empty, so there is no data
that a write could damage. ntfs opens and reads the file without an error,
so users only notice when a write fails. The file needs no repair first: a
write removes the old mapping pairs, and ntfsck finds no error after a
write or a delete. After a write, Windows 11 reads the right contents and
chkdsk finds no error either (4 and 64 KiB clusters). A fix for ntfs3 has
been posted, but it does not change files that are already on a volume.

Tested in QEMU on x86_64 with KASAN and lockdep, on files of one and of
many runs and on named streams, with 4, 16 and 64 KiB clusters. Without the
patch, writing and extending fail with EIO, and so does deleting a named
stream. With it, all of this works, the contents are right after a new
mount, and no cluster has two owners.

The problem was found by an AI assistant (Claude) that compared what ntfs
and ntfs3 write. It also wrote the fix and this message.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Richard Varone <rich.varone271@gmail.com>
---
Based on ntfs-next d2faffaa16da. It changes the same function as "ntfs:
map all extents if the first one has a single cluster" v2, Message-ID
<20261222114623.154272-1-rich.varone271@gmail.com>, which is reviewed but
not applied yet. They apply in either order, and the tests of both pass
with both.

The ntfs3 fix is "fs/ntfs3: drop the mapping pairs when a file loses all
its clusters" v2, Message-ID <20261223-ntfs3-03-2-v2@snowrabbit.org>.

To reproduce: mount with ntfs3, write 32 KiB to a file, sync, truncate
it to 0, unmount, mount with ntfs and append to the file. For a named
stream, mount ntfs with streams_interface=windows, and touch the file
itself, not the stream, after the truncate, or ntfs3 does not write the
change to the disk.

 fs/ntfs/runlist.c | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/fs/ntfs/runlist.c b/fs/ntfs/runlist.c
index 2399f4b08532..bc3ceab42336 100644
--- a/fs/ntfs/runlist.c
+++ b/fs/ntfs/runlist.c
@@ -805,6 +805,7 @@ struct runlist_element *ntfs_mapping_pairs_decompress(const struct ntfs_volume *
 	u16 rlpos;		/* Current runlist position in units of struct runlist_elements. */
 	u8 b;			/* Current byte offset in buf. */
 	u64 lowest_vcn;		/* Raw on-disk lowest_vcn. */
+	bool empty;		/* The attribute has no clusters. */
 
 #ifdef DEBUG
 	/* Make sure attr exists and is non-resident. */
@@ -833,19 +834,20 @@ struct runlist_element *ntfs_mapping_pairs_decompress(const struct ntfs_volume *
 
 	/*
 	 * An empty mapping-pairs array is valid only for a zero-length
-	 * attribute.
+	 * attribute.  The array of such an attribute need not be empty: ntfs3
+	 * leaves the old mapping pairs in place when it truncates a file to
+	 * zero.  Ignore them, as their clusters can belong to other files by now.
 	 */
-	if (!*buf &&
-	    (vcn ||
-	     le64_to_cpu(attr->data.non_resident.highest_vcn) !=
-		     (u64)(vcn - 1) ||
-	     le64_to_cpu(attr->data.non_resident.allocated_size) ||
-	     le64_to_cpu(attr->data.non_resident.data_size) ||
-	     le64_to_cpu(attr->data.non_resident.initialized_size))) {
+	empty = !vcn &&
+		le64_to_cpu(attr->data.non_resident.highest_vcn) == (u64)-1 &&
+		!attr->data.non_resident.allocated_size &&
+		!attr->data.non_resident.data_size &&
+		!attr->data.non_resident.initialized_size;
+	if (!*buf && !empty) {
 		ntfs_error(vol->sb, "Invalid empty mapping pairs array.");
 		return ERR_PTR(-EIO);
 	}
-	if (!vcn && !*buf && old_runlist && old_runlist->rl) {
+	if (empty && old_runlist && old_runlist->rl) {
 		*new_rl_count = old_runlist->count;
 		return old_runlist->rl;
 	}
@@ -863,7 +865,7 @@ struct runlist_element *ntfs_mapping_pairs_decompress(const struct ntfs_volume *
 		rl->length = vcn;
 		rlpos++;
 	}
-	while (buf < attr_end && *buf) {
+	while (!empty && buf < attr_end && *buf) {
 		/*
 		 * Allocate more memory if needed, including space for the
 		 * not-mapped and terminator elements. kvzalloc()

base-commit: d2faffaa16da0376ba82dd6987be0056e8d28244
-- 
2.56.1

