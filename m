Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797062084;
	b=TJUy8bK2pJ8Gjvemq7qCDS2W4xEpETEDFYlEsdpjkRDYuMCMLVa4SO6r6wzcmJz8K2Si
	 wxfvUDPFSYZ1Ch2hEvXNs/dknmr/Jrk4ojxDQEdujXTxcEHujTIRiAX86LexTZlycJFEC
	 RqgMGhWEaCMeQecWh5x+fDKyaImnAcVSqrVXmcJJ/h/N9kn9zMkYDkoms9YJRqFpiwZxo
	 jhAWbRiDGC2eV0EOb6rIXd0rH1kE2HYS3buIJj8rB7rFdzfwOpFrHA+sM+TY36L7RECLZ
	 bqvDcPaSuNOCOrXPoM/MnLkdsySfmAbGTn7eqEcY9l4FI024fJn4MkqE1gVFP7F8vMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797062084;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=/JJTFMGKfWPHpf5QLhEPKSNtLnx1+QaISUa1wabbYjo=;
	b=GtNdIeyaFsCovdWNYbfPschCEtMMXv3sCiobjLYNRHMEKsv51NuUilk3LvNc3agJBGCK
	 1bjVqd3Vy2jg2EKTbwp/1oy+F7p9PHNyAoYR5kpVzB/s+tGoczcgLUKMgE6WcBq0+cXXq
	 PPrGilnG20Fgspp/E8+jdQki2knunfp/ucF/lXj21056iI0bQDnuYDrWABaqiv27HfqTJ
	 0wBizXVx126gKbzxj7t1/oZwycFmGYbhuJCFN8h1TPdHnxmiGR+iYSF9Ka/BE80MRdS5n
	 WDbERPzA/Y/ui/FRjJGxYT23WWdGfvzXcZ4+dHl1b3f45Sc6KPPE15+wo/jxPjzj3CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HyHumYng;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91022606A31A
	for <ntfs@lists.linux.dev>; Sat, 12 Dec 2026 07:54:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91022606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HyHumYng
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=/JJTFMGKfWPHpf5QLhEPKSNtLnx1+QaISUa1wabbYjo=;
	b=HyHumYngbeNu1IgG4r2nqsrJKwEtw8x9e1ZFc3UPwOHHwAtllL9rvWMSbHCFJG
	7SxeWqJ+0JdIUA2hoOHUQ5bvJZwj/01SqT5t43pXQ0tr4RcsF9DJwq9wtoucR/mI
	PNWX5FtLE89bovXVEP8Nr5IgCoTi+XKyqtFu+MA3fH3fw=
Received: from [IPV6:2409:8900:1a93:1297:e020:1c88:87f9:8bec] (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3v7ux_RxrbayPNw--.38113S2;
	Sat, 12 Dec 2026 15:54:28 +0800 (CST)
Message-ID: <ac9b6f2b-9edb-42d4-9a27-d22b2b65a44b@163.com>
Date: Sat, 12 Dec 2026 15:54:25 +0800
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
Subject: Re: [PATCH v9 13/18] ntfs: zero a write fault's new cluster before
 the runlist shows it
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>,
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org,
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>,
 stable@vger.kernel.org
References: <20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me>
 <20261211-b4-ntfs-delalloc-fixes-v9-13-989a44664d2d@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v9-13-989a44664d2d@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3v7ux_RxrbayPNw--.38113S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3ArWDZr1kAw1fAry3ZF1fJFb_yoW3ArWUpr
	ZxKFZxKws3Xr9Fgrs3tw1UXa4F934fKryjg348Jr1fZan0qw1xWF1DKas3uF1fKrWrAr1D
	Jr4jg3y7uFZ8Z3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U5nYwUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6hSOWWsc-bS6hQAA3o



在 2026/12/12 06:02, Ernest Borowski via B4 Relay 写道:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> A write fault into a hole of a file mapped with mmap() allocates
> clusters in ntfs_write_da_iomap_begin_non_resident(). It calls
> ntfs_attr_map_cluster(), which puts the new cluster numbers into
> the runlist and drops the runlist lock and mrec_lock. Only after that
> does ntfs_write_da_iomap_begin_non_resident() zero the clusters on disk
> with ntfs_dio_zero_range(). The faulting folio is in the page cache, but
> when a cluster is larger than the folio, the rest of the cluster is not.
> Until the zeroing is done, a read of that rest through read(), another
> mapping or splice() finds the new cluster in the runlist and reads
> its old contents, such as data of a deleted file. The page cache keeps
> that stale copy after the zeroing, so the old data stays visible until
> those folios are dropped.
> 
> Reproducer: on a volume with 64 KiB clusters, fill the free space with a
> file of a marker pattern and delete it. Create a sparse file and store
> single bytes into its holes through a shared mapping. Meanwhile, other
> processes drop the range being faulted in from the page cache with
> fadvise(DONTNEED) and read it through new mappings and splice().
> The marker shows up within seconds.
> 
> When the faulting range does not cover whole clusters, zero the new
> clusters in ntfs_attr_map_cluster() before they are merged into
> the runlist. Only direct I/O still zeroes after the mapping.
> 
> Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> ---
>   fs/ntfs/attrib.c | 28 +++++++++++++++++++++++++---
>   fs/ntfs/attrib.h |  3 ++-
>   fs/ntfs/iomap.c  | 14 ++++++++++----
>   3 files changed, 37 insertions(+), 8 deletions(-)
> 
> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 6bcb35c52b2..60fe4a7d4e8 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -5630,7 +5630,7 @@ static void ntfs_map_cluster_rehold(struct ntfs_volume *vol, bool was_delalloc,
>   
>   int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
>   		s64 *lcn_count, s64 max_clu_count, bool *balloc, bool update_mp,
> -		bool skip_holes)
> +		bool skip_holes, bool zero_new)
>   {
>   	struct ntfs_inode *base_ni = ntfs_base_inode(ni);
>   	struct ntfs_volume *vol = ni->vol;
> @@ -5738,6 +5738,26 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
>   	WARN_ON(rlc->vcn != vcn);
>   	lcn = rlc->lcn;
>   	clu_count = rlc->length;
> +	/*
> +	 * Zero the clusters before the runlist shows them: from then on
> +	 * readers map them, and they must not see what the clusters held
> +	 * before.
> +	 */
> +	if (zero_new) {
> +		err = ntfs_dio_zero_range(VFS_I(ni),
> +					  ntfs_cluster_to_bytes(vol, lcn),
> +					  ntfs_cluster_to_bytes(vol, clu_count));
> +		if (err) {
> +			ntfs_map_cluster_rehold(vol, was_delalloc, clu_count);
> +			if (ntfs_cluster_free_from_rl(vol, rlc)) {
> +				ntfs_error(vol->sb,
> +					   "Failed to free clusters that could not be zeroed.");
> +				NVolSetErrors(vol);
> +			}
> +			kvfree(rlc);
> +			goto out;
> +		}
> +	}
>   	old_rl_count = ni->runlist.count;
>   	old_rl = kmemdup(ni->runlist.rl,
>   			 old_rl_count * sizeof(*old_rl), GFP_NOFS);
> @@ -6400,7 +6420,8 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
>   						NTFS_INODE_MUTEX_NORMAL);
>   				down_write(&ni->runlist.lock);
>   				err = ntfs_attr_map_cluster(ni, vcn, &lcn, &alloc_cnt,
> -							    try_alloc_cnt, &balloc, false, false);
> +							    try_alloc_cnt, &balloc, false, false,
> +							    false);
>   				up_write(&ni->runlist.lock);
>   				mutex_unlock(&base_ni->mrec_lock);

Hi Ernest,
    Thanks for the patch.
    Looking at this loop in ntfs_attr_fallocate(): it allocates clusters
  for holes below initialized_size and only zeroes them with 
ntfs_dio_zero_range()
  after ntfs_attr_map_cluster() has merged them into the runlist. While
ntfs_fallocate() holds inode_lock and invalidate_lock during zeroing, if
ntfs_dio_zero_range() fails, it jumps to out and leaves those unzeroed
clusters mapped below initialized_size, so later reads could see old
disk data.
    Could we pass zero_new = true here and drop the ntfs_dio_zero_range()
below in a separate follow-up patch, so failed zeroing frees the
clusters before they enter the runlist? That way this series stays
focused on the write fault path. What do you think? Looking forward to
your opinion.

Thanks,
Baolin.

>   				if (err)
> @@ -6433,7 +6454,8 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
>   		mutex_lock_nested(&base_ni->mrec_lock, NTFS_INODE_MUTEX_NORMAL);
>   		down_write(&ni->runlist.lock);
>   		err = ntfs_attr_map_cluster(ni, vcn, &lcn, &alloc_cnt,
> -					    try_alloc_cnt, &balloc, false, false);
> +					    try_alloc_cnt, &balloc, false, false,
> +					    false);
>   		up_write(&ni->runlist.lock);
>   		mutex_unlock(&base_ni->mrec_lock);
>   		if (err || fatal_signal_pending(current))
> diff --git a/fs/ntfs/attrib.h b/fs/ntfs/attrib.h
> index f7bb397b5b1..acd8ac87b5e 100644
> --- a/fs/ntfs/attrib.h
> +++ b/fs/ntfs/attrib.h
> @@ -94,7 +94,8 @@ int ntfs_attr_size_bounds_check(const struct ntfs_volume *vol,
>   int ntfs_attr_can_be_resident(const struct ntfs_volume *vol,
>   		const __le32 type);
>   int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
> -		s64 *lcn_count, s64 max_clu_count, bool *balloc, bool update_mp, bool skip_holes);
> +		s64 *lcn_count, s64 max_clu_count, bool *balloc, bool update_mp,
> +		bool skip_holes, bool zero_new);
>   int ntfs_attr_record_resize(struct mft_record *m, struct attr_record *a, u32 new_size);
>   int ntfs_resident_attr_value_resize(struct mft_record *m, struct attr_record *a,
>   		const u32 new_size);
> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index b89349ae33b..9bfb0c1b182 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c
> @@ -634,7 +634,7 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
>   	struct ntfs_volume *vol = ni->vol;
>   	loff_t vcn_ofs, rl_length;
>   	s64 vcn, start_lcn, lcn_count;
> -	bool balloc = false, update_mp;
> +	bool balloc = false, update_mp, zero_new;
>   	int err;
>   	s64 max_clu_count =
>   		ntfs_bytes_to_cluster(vol, round_up(length, vol->cluster_size));
> @@ -644,10 +644,17 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
>   
>   	update_mp = ntfs_iomap_flags & (NTFS_IOMAP_FLAGS_DIO | NTFS_IOMAP_FLAGS_MKWRITE) ||
>   			NInoAttr(ni) || ni->mft_no < FILE_first_user;
> +	/*
> +	 * A write fault into a hole dirties only the faulting folio: the rest
> +	 * of a cluster that the folio does not cover has to be zeroed on disk
> +	 * before other readers can map the cluster.
> +	 */
> +	zero_new = ntfs_iomap_flags & NTFS_IOMAP_FLAGS_MKWRITE &&
> +		   (offset | length) & vol->cluster_size_mask;
>   	down_write(&ni->runlist.lock);
>   	err = ntfs_attr_map_cluster(ni, vcn, &start_lcn, &lcn_count,
>   			max_clu_count, &balloc, update_mp,
> -			ntfs_iomap_flags & NTFS_IOMAP_FLAGS_WRITEBACK);
> +			ntfs_iomap_flags & NTFS_IOMAP_FLAGS_WRITEBACK, zero_new);
>   	up_write(&ni->runlist.lock);
>   	mutex_unlock(&mrec_ni->mrec_lock);
>   	if (err)
> @@ -672,8 +679,7 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
>   	iomap->addr = ntfs_cluster_to_bytes(vol, start_lcn) + vcn_ofs;
>   
>   	if (balloc == true) {
> -		if (flags & IOMAP_DIRECT ||
> -		    ntfs_iomap_flags & NTFS_IOMAP_FLAGS_MKWRITE) {
> +		if (flags & IOMAP_DIRECT) {
>   			loff_t end = offset + length;
>   
>   			if (vcn_ofs || ((vol->cluster_size > iomap->length) &&
> 

