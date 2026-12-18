Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797569495;
	b=G8lKwGwT2wqets2C+6Hrygo6KdbSaQP4rmwVY8fDds94ug2t/dsM20LXvssVOewx58Vy
	 P1Rk1zELDp46k9CdphP7OgoXfLseuOj0slGmBolbI4PhCrSJ3yutoy1CEIaG4c+GISxUi
	 G3+CwgNdkIC7Iuw5tdxezBfq//IMAhRvdT8sXBIA4xIzgkAChZJ8GLB4uHoWV5hwFK57R
	 xG7juJ3nbOve8//RYB/zxUgJE9cxJiKLbA9RtD89fECgxXEpEXACQoHr/nNFd3C5NTQx5
	 SGNRynv3ZqU0au8PRkXPbd9iseA3YuGREGgVcUQOhVNTDdHwpVx4pu1IsSPfxMcVt1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797569495;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=GZIKVIRTqM+VCmjz1KpQ+NmgmZ54bRfcESrymZmTy7E=;
	b=LEfPVQ0q8eBNq6I5u02UHVPlVxGLvVqOmOUZ7Tj1ufRG+jYeCo4bTNAAyE1LEFecBRDG
	 aeEA4cy3SxIt0g6bq5TCMsTtVTOnnii3fm/vbMxcVH+y45um7WjkMvqDVCUbN8VWooWsn
	 6qMpnB7rSzzt8uc2+DtAkeGQokN4/MPIHTjn/cAnm+bLW34KgzwvcnY7CWgkBolXpZtOQ
	 Ihdbi2HOLgRHOxnlymHGREMdiEvRzEb324QVRoNJupL59q4/ua8v5GNePabzf478M1xZW
	 A0YP6+c2/7i7e7/epg7KLzSDFhkL5jGV1qRMpZJUDBHXw07SZIVjzxe2QAcMB6fiSjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VqRWbprw;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDCD6606A31D
	for <ntfs@lists.linux.dev>; Fri, 18 Dec 2026 04:51:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDCD6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VqRWbprw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=GZIKVIRTqM+VCmjz1KpQ+NmgmZ54bRfcESrymZmTy7E=;
	b=VqRWbprwQ9vlcFus9/YWQfiG05RL0Fyap3onmdHZvV//PKxNaOxUbFTq/MYwcE
	ABjwZMDxvBRlViM6JdXztzYyD+Ti4EcrzANwbRM2t3mX2MsnZxUFXwN6q3xCnddQ
	QdDBQVbEfm6hoVrAuPPe8fxv9qB5EcQc0kC2I75XoQQKs=
Received: from [IPV6:2409:8951:5e1a:701:3fcf:3aae:9640:4cbe] (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgAHuqG9uyRrZEDTMQ--.62600S2;
	Fri, 18 Dec 2026 12:51:10 +0800 (CST)
Message-ID: <07521e4c-f627-4f9a-8b94-b0d5f89ad776@163.com>
Date: Fri, 18 Dec 2026 12:51:09 +0800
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
Subject: Re: [PATCH v2] ntfs: fix bio sector and length for unaligned
 synchronous attribute writes
To: Kyungjae Lee <holyting07@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev
References: <20261217113513.568-1-holyting07@gmail.com>
 <20261217145211.213495-1-holyting07@gmail.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261217145211.213495-1-holyting07@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:QCgvCgAHuqG9uyRrZEDTMQ--.62600S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Xr1xXw1fCF4DCrWxCw15urg_yoWxJr18pF
	s7Kr9xtr4DJr9ruwsa9r4DXFyFyrWfKF4UWa97G347C3Z8KwnrKF18K34kWa4rGrZ3Gr1v
	q3WYk347uF1DZrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UjFAXUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6h4CzGsku7643wAA3X



在 2026/12/17 22:52, Kyungjae Lee 写道:
> ntfs_inode_attr_pwrite() can write an attribute range synchronously.
> ntfs_ib_write() uses this for directory index (INDX) blocks when
> icx->sync_write is set, which ntfs_icx_ib_sync_write() does when
> ntfs_inode_sync_filename() updates the parent directory entry during
> inode writeback.  ntfs_inode_attr_pwrite() also forces a synchronous
> write for attribute inodes whose base inode has no link left.
> 
> The synchronous path builds the bio from the start of the folio and
> ignores the offset of the data inside it:
> 
>   - the VCN is taken from folio->index, and lcn_folio_off is only set
>     when the cluster is larger than a page, so the bio is aimed at the
>     cluster holding the start of the folio instead of the one holding
>     the data;
>   - the bio length is min(run bytes, folio_size(folio)) while the data
>     starts at 'offset', so bio_add_folio(bio, folio, length, offset) can
>     cover up to 'offset' bytes past the end of the folio.
> 
> An index block that does not start at a folio boundary (index records
> smaller than the folio, e.g. 2048-byte records with 4K pages, or the
> default 4096-byte records with 16K pages) is therefore written to the
> wrong place on disk, which corrupts the directory index. When the run
> extends past the folio, the write also reads memory beyond the folio
> and stores it on disk:
> 
>    BUG: KASAN: use-after-free in copy_folio_from_iter_atomic+0xa10/0x1920
>    Read of size 2048 at addr ffff8880192b8000 by task kworker/u8:0/13
> 
> Write the sectors that hold the copied range instead: round the start
> of the range down and its end up to the volume sector size, derive the
> VCN and the offset inside the cluster from the byte position of that
> start, count the clusters from it, limit each bio to the rest of the
> run and of the range, and start following runs at offset 0 of their
> first cluster.  The volume sector size is a multiple of the logical
> block size, so bi_sector and bi_size stay aligned also for writes that
> do not start on a sector boundary, such as the 1-byte $BITMAP updates.
> The rest of those sectors is uptodate in the folio, which is either
> filled completely or read before the copy.
> 
> The problem was found by code review with an AI assistant and confirmed
> under QEMU on x86_64 with KASAN and on arm64 with 16K pages.
> 
> Fixes: af0db57d4293 ("ntfs: update inode operations")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-4-8
> Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
> ---
> v2:
>   - Round the written range to the volume sector size, so that bi_sector
>     and bi_size stay aligned to the logical block size when the range
>     does not start or end on a sector boundary (Sashiko review of v1).
>   - Write only the sectors holding the range instead of the rest of the
>     folio.
> v1: https://lore.kernel.org/all/20261217113513.568-1-holyting07@gmail.com/
> 
> Tested on ntfs-next 5d353714fb45 with KASAN:
>   - x86_64, 2048-byte index records: without the patch the directory
>     index is corrupted after an append and sync; with it all index
>     blocks stay in place.
>   - x86_64, loop devices with 512-byte and 4096-byte logical blocks
>     (mkntfs -s 512 / -s 4096, 4K and 64K clusters): create, append,
>     rename and unlink in a directory with sync, and an O_TMPFILE file
>     with large xattrs linked afterwards. Everything matches after a
>     remount and with ntfsls/ntfscat, and every bio built by the
>     synchronous path is aligned to the logical block size.
>   - arm64 with 16K pages, 4K and 64K clusters: the directory index is
>     no longer corrupted.
> Builds without warnings with W=1. A reproducer has been sent privately
> to the maintainers.
> 
>   fs/ntfs/inode.c | 28 ++++++++++++++++++----------
>   1 file changed, 18 insertions(+), 10 deletions(-)
> 
> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index 9ce6d028ebe0..e2618ef8426a 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c
> @@ -4022,17 +4022,28 @@ static s64 __ntfs_inode_non_resident_attr_pwrite(struct inode *vi,
>   		if (sync) {
>   			struct ntfs_volume *vol = ni->vol;
>   			s64 lcn, lcn_count;
> -			unsigned int lcn_folio_off = 0;
> +			unsigned long end;
> +			unsigned int lcn_folio_off;
>   			struct bio *bio;
>   			u64 rl_length = 0;
>   			s64 vcn;
>   			struct runlist_element *rl;
>   			int bio_err;
>   
> +			/*
> +			 * The bio must be aligned to the logical block size.
> +			 * Write the whole sectors holding the copied range; the
> +			 * rest of them is uptodate in the folio.
> +			 */
> +			end = round_up(offset + attr_len, vol->sector_size);
> +			offset = round_down(offset, vol->sector_size);
> +			lcn_folio_off = (folio_pos(folio) + offset) &
> +					vol->cluster_size_mask;
>   			lcn_count = max_t(s64, 1,
> -					  ntfs_bytes_to_cluster(vol, attr_len +
> +					  ntfs_bytes_to_cluster(vol, lcn_folio_off +
> +								end - offset +
>   								vol->cluster_size - 1));
> -			vcn = ntfs_pidx_to_cluster(vol, folio->index);
> +			vcn = ntfs_bytes_to_cluster(vol, folio_pos(folio) + offset);

Hi Kyungjae,
    Thanks for the patch.
    ntfs_pidx_to_cluster() in ntfs.h has no callers left after this
patch,it can go as well.
    What do you think? Looking forward to your opinion.

Thanks,
Baolin.

>   
>   			do {
>   				down_write(&ni->runlist.lock);
> @@ -4052,11 +4063,6 @@ static s64 __ntfs_inode_non_resident_attr_pwrite(struct inode *vi,
>   				}
>   				up_write(&ni->runlist.lock);
>   
> -				if (vol->cluster_size_bits > PAGE_SHIFT) {
> -					lcn_folio_off = folio->index << PAGE_SHIFT;
> -					lcn_folio_off &= vol->cluster_size_mask;
> -				}
> -
>   				bio = bio_alloc(vol->sb->s_bdev, 1, REQ_OP_WRITE,
>   						GFP_NOIO);
>   				bio->bi_iter.bi_sector =
> @@ -4064,8 +4070,10 @@ static s64 __ntfs_inode_non_resident_attr_pwrite(struct inode *vi,
>   							lcn_folio_off);
>   
>   				length = min_t(unsigned long,
> -					       ntfs_cluster_to_bytes(vol, rl_length),
> -					       folio_size(folio));
> +					       ntfs_cluster_to_bytes(vol, rl_length) -
> +					       lcn_folio_off,
> +					       end - offset);
> +				lcn_folio_off = 0;
>   				if (!bio_add_folio(bio, folio, length, offset)) {
>   					ret = -EIO;
>   					bio_put(bio);
> 
> base-commit: 5d353714fb45847a841faf7b95bc21eec347249f

