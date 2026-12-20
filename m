Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797776429;
	b=qTP2X/ayw3V4PRJjBDAzaER6EPmgrP60EV8FCQiCLjfeXJnVvM6/SlJMpOT2JhdIpL5j
	 +3RtKzaJwCO0Z4M0w7ixyOsB3Y3DKyENz4OBBkYRmU1w/gNx1kqjnjApPMgG8ESIF5BaB
	 qfChPNnVFFn5gofkdFp1ge5nuckOMbE0s5Ll+9x2eyMbMj1WTfC10B0AJjMYVShBZXMM7
	 Jd5+/vWSzyUtAuqQGfRz+W1V+/vSZu7PHkisz8fWmcyaNZ4eEgm+xoZcNofVZp3IpQzOv
	 oA4673/SjD2yIUgmScOaZiesDi9DyVW2rEFWYJiBQi1rpLhUZEA7LNEU+KUAq9Bo2vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797776429;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=zmlWnYopMYa+rwOy4dn/dEkzo1Wwf3V1WCfMq7mJLyg=;
	b=jzibtJeEFBOq0cuIZDYrQGaMAp0CSp28CZbgCFs/tuHs+5BNkYeBcyfkW7mpXVfveIrD
	 N4xL7JUE98j5WcRfP1Phw8uaD+UX/5/PdJY7qDso/mVzz/BKfkwRGtgBActQ3Qop0ExU1
	 pSdwzMqs7pzSlMrDkKWzGejPi7O4nrl9bo8g5l9BwoJhGrXSgTaYddeHJ0PuaAulC0yWO
	 gioOf3gCwOFxQp3www0LNZ7Xf+A/kOxojADTaaWfpaplbd65WnYYM+s0UDTvlTDrgG0BS
	 vaAkMJS00vSCxT6/KnD99iE1k7FSy7CG+FaFTso7a4vc2NQjLlnvdRFUa7PiWpwmvIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="TdamJ/Dh";
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAEFD606A325
	for <ntfs@lists.linux.dev>; Sun, 20 Dec 2026 14:20:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAEFD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TdamJ/Dh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=zmlWnYopMYa+rwOy4dn/dEkzo1Wwf3V1WCfMq7mJLyg=;
	b=TdamJ/DhW4Z/TyQciG8SkKlASv6XKnZ/ZnIV+7qS985BfX71e4jo0S9lE4KtXb
	LzGP5HJkWeEHi+IJxznjoMcwaYq1FH84+60QMnDmpw8FlYSlwc+7O2KzHh+o4bXg
	XEMnf2V8forTvqd2CJ1zD89i8sypFu/4RfEZfvk5WcSqc=
Received: from [IPV6:2409:8951:626:808:aca2:62a7:bcd7:4fe1] (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3P+gU5Cdr_pYNPg--.11575S2;
	Sun, 20 Dec 2026 22:20:06 +0800 (CST)
Message-ID: <41ff2aed-51bb-440a-ba6c-e32ea5a9f1d1@163.com>
Date: Sun, 20 Dec 2026 22:20:04 +0800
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
Subject: Re: [PATCH] ntfs: do not write a compression block past its allocated
 clusters
To: Kyungjae Lee <holyting07@gmail.com>, linkinjeon@kernel.org,
 hyc.lee@gmail.com, ernest.borowski.git@proton.me
Cc: liubaolin@kylinos.cn, ntfs@lists.linux.dev
References: <20261220024716.399508-1-holyting07@gmail.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261220024716.399508-1-holyting07@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3P+gU5Cdr_pYNPg--.11575S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Jr4ktFyrAw18WFyrXw45GFg_yoW7Kw1rpr
	W7Kr13trZYqFy2gwsxXr4j9FyrCr1rKr1Dur1xJr17urn8Zan7KFWDKrsYgryjkrZ7uw4D
	tw4kC34xur98ZF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U2hFsUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6RfirWsn5BcaqAAA38



在 2026/12/20 10:47, Kyungjae Lee 写道:
> ntfs_write_cb() allocates the clusters for a compression block with
> ntfs_cluster_alloc(..., is_contig = true, ...) and then writes the whole
> block in one bio starting at the first cluster it got, without looking
> at the length of that run.  A contiguous request can come back shorter
> than asked: within a bitmap page the allocator ends the run at the first
> cluster in use, and ntfs_attr_map_cluster() and ntfs_attrlist_repack()
> handle that.  ntfs_write_cb() does not, so the rest of the block is
> written over the clusters that follow the run, which are in use by
> other files or by metadata.  The run is normally short because the next
> cluster is allocated, so this happens when free space is fragmented.
> 
> The overwritten clusters can hold other users' file data, directory
> index blocks or $MFT records.
> 
> When the run is short, ask again for the rest, and write each run with
> its own bio, so the block lands only on the clusters allocated for it.
> Asking for a non-contiguous allocation instead is not enough: on a
> volume whose free space is in one-cluster pieces it fails with -ENOSPC
> although enough clusters are free.
> 
> The problem was found by code review with an AI assistant and confirmed
> under QEMU on x86_64 on v7.4-rc7 and on ntfs-next.
> 
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-4-8
> Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
> ---
>   fs/ntfs/compress.c | 80 +++++++++++++++++++++++++++++++---------------
>   1 file changed, 55 insertions(+), 25 deletions(-)
> 
> diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
> index 688d132..5b06e19 100644
> --- a/fs/ntfs/compress.c
> +++ b/fs/ntfs/compress.c
> @@ -1356,9 +1356,10 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
>   	static char twozeroes[] = {0x02, 0xb0, 0x00, 0x00, 0x00};
>   	/* more compressed zeroes, to be followed by some count */
>   	static char morezeroes[] = {0x03, 0xb0, 0x02, 0x00};
> -	s64 bio_lcn, bio_pos;
> -	struct runlist_element *rlc, *rl;
> -	int i, err;
> +	struct runlist_element *rlc, *rl, *run, *piece;
> +	int i, err, nr_runs;
> +	s64 got;
> +	u32 done;
>   	u32 cb_clusters = ni->itype.compressed.block_clusters;
>   	size_t new_rl_count;
>   	struct bio *bio = NULL;
> @@ -1431,34 +1432,63 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
>   
>   	new_length = ntfs_bytes_to_cluster(vol, round_up(bio_size, vol->cluster_size));
>   
> -	rlc = ntfs_cluster_alloc(vol, new_vcn, new_length, -1, DATA_ZONE,
> -			false, true, true);
> -	if (IS_ERR(rlc)) {
> -		err = PTR_ERR(rlc);
> +	/*
> +	 * A contiguous request comes back shorter when the next cluster is in
> +	 * use.  Ask again for the rest, and write each run on its own, never
> +	 * past the clusters allocated here.
> +	 */
> +	rlc = kvcalloc(new_length + 1, sizeof(*rlc), GFP_NOFS);
> +	if (!rlc) {
> +		err = -ENOMEM;
>   		goto out;
>   	}
> -
> -	bio_lcn = rlc->lcn;
> -	bio_pos = ntfs_cluster_to_bytes(vol, bio_lcn);
> -	bio = bio_alloc(vol->sb->s_bdev, DIV_ROUND_UP(bio_size, PAGE_SIZE),
> -			REQ_OP_WRITE, GFP_NOIO);
> -	bio->bi_iter.bi_sector = ntfs_bytes_to_bio_sector(bio_pos);
> -
> -	for (i = 0; bio_size; i++) {
> -		unsigned int len = min_t(unsigned int, bio_size, PAGE_SIZE);
> -
> -		if (bio_add_page(bio, ws->pages[i], len, 0) != len) {
> -			err = -EIO;
> -			bio_put(bio);
> +	rlc[0].vcn = new_vcn;
> +	rlc[0].lcn = LCN_RL_NOT_MAPPED;
> +	for (got = 0, nr_runs = 0; got < new_length; ) {
> +		piece = ntfs_cluster_alloc(vol, new_vcn + got, new_length - got,
> +					   -1, DATA_ZONE, false, true, true);
> +		if (IS_ERR(piece)) {
> +			err = PTR_ERR(piece);
>   			goto free_rlc;
>   		}
> -		bio_size -= len;
> +		for (run = piece; run->length && got < new_length; run++) {
> +			rlc[nr_runs++] = *run;
> +			got += run->length;
> +		}
> +		kvfree(piece);
> +		rlc[nr_runs].vcn = new_vcn + got;
> +		rlc[nr_runs].lcn = LCN_RL_NOT_MAPPED;
> +		rlc[nr_runs].length = 0;
>   	}
>   
> -	err = submit_bio_wait(bio);
> -	bio_put(bio);
> -	if (err)
> -		goto free_rlc;
> +	for (run = rlc, done = 0; done < (u32)bio_size; run++) {
> +		u32 run_end = min_t(u32, bio_size,
> +				    done + ntfs_cluster_to_bytes(vol, run->length));
> +
> +		bio = bio_alloc(vol->sb->s_bdev,
> +				DIV_ROUND_UP(run_end - done, PAGE_SIZE) + 1,
> +				REQ_OP_WRITE, GFP_NOIO);
> +		bio->bi_iter.bi_sector =
> +			ntfs_bytes_to_bio_sector(ntfs_cluster_to_bytes(vol, run->lcn));
> +		for (i = done; i < run_end; ) {
> +			unsigned int pofs = offset_in_page(i);
> +			unsigned int len = min_t(unsigned int, PAGE_SIZE - pofs,
> +						 run_end - i);
> +
> +			if (bio_add_page(bio, ws->pages[i >> PAGE_SHIFT], len,
> +					 pofs) != len) {
> +				err = -EIO;
> +				bio_put(bio);
> +				goto free_rlc;
> +			}
> +			i += len;
> +		}
> +		err = submit_bio_wait(bio);
> +		bio_put(bio);
> +		if (err)
> +			goto free_rlc;
> +		done = run_end;
> +	}
>   
>   	/* Do not discard the old compression block until the new one is safe. */
>   	err = ntfs_non_resident_attr_punch_hole(ni, new_vcn, cb_clusters);
> 
> base-commit: 2b1076d090983d56320f6054f2b6c2141997429a


Hi Kyungjae,
    Thanks for the patch.
    But there is a fix for this on the list already: 1/8 of Ernest's
"ntfs: compressed write fixes" series, "ntfs: allocate and write a
compression block run by run", first sent on December 10 and now at
v4:
https://lore.kernel.org/ntfs/20261215-b4-ntfs-compress-fix-v4-0-e1a889d07151@proton.me/

    It does the same thing, asking for the rest of the block and writing
one bio per run.  The difference is on the write side: yours waits
for every run, his submits them all under a plug and waits once, so
it also covers sashiko's point about the latency of up to sixteen
synchronous writes per block.  I have reviewed and tested that one.

    Both patches change the same lines, so only one of them can go in,
and his applies on its own to today's ntfs-next.  I would drop this
one in favour of that, unless Namjae prefers the simpler one here.

    What do you think?  Looking forward to your opinion.

Thanks,
Baolin.

