Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335917;
	b=YJtIDvA/7kuftBIlYLZzY85v1cFjUMikKIESpBJv+zrKMneOVLO6w9AxINyIXGo/fPUp
	 ZNUUh65WVxKpQsUnKyT//Yv9hCIUJ1FWT8ekvSHVp3cBGiajODudr2Y3av2q9o7RHvUVC
	 zJiTE0P8JNpBSots6po7X68kiBWx1K/jE4nMtmSMZxdm8YTC7PFyqcUVnaZ9aZw4wtmPe
	 2rVUPDVVtUe6bsiy3Mq58vu0dYgAE41blo6R8Q25p4dRuzxorv+S3klCELZLFe29/W3I6
	 p7Nt9ZYekoFtF/KfHFNaVnOpzingWP9j/CPXHi5LzMIPiCPhdBp2qY+dm8w6brmIBWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335917;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=hmemZrLhDhBidN7V8go//6rxmdDBqr2HJAadx52Y+DY=;
	b=3FUXJGfsdQ7mXnP2DRFnCsnQpSA79lqa4aX+0oSD7niiv5cmSZ1j4EiT6feEL71Lcjp4
	 GyqflwbwOVvdzRnzoGQfU5yYsrk1mmSINplj7HbFImJNZ9w0Pnj/F1cQD8118fBy7Yim8
	 ygi850wpSAnsJXSmTWdRmeXComy98Yp8/Rv5cWPaRAt209F+rIiypSzcYQi48jka2Fenc
	 J4P/QvhvieDdEHr/+bvfUj9CLxvR9XaI42o1Jhj2Q9CMp3/KPlQ8n1KtD/3bjN9TCqtrW
	 NPNTZGvAgxHdh1LM7ORDyyZOMjvvp8qeHd56YPwTh0EjQvRTquUqzLFQP+ZBZTl9zPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lNjyC33K;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12B50606A32C
	for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 11:58:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12B50606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lNjyC33K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=hmemZrLhDhBidN7V8go//6rxmdDBqr2HJAadx52Y+DY=;
	b=lNjyC33KUqLI81WNFrLaYNQ+FX9vcaBTjEgBAajz/KG8n9uuXD9uRlS/YqF0nT
	Cf+ARxieOzPDuUHi1jYLuVdk0dNsMoXwo0DeVGYQvifMyPJAGHgghTP1WYcKKNP/
	6B99+1OV1RHtivXkQeRqz4yyGwhjS26CKi+HDV7Psy8nI=
Received: from [IPV6:2409:8900:1e87:de41:1d6b:232f:3a97:dae5] (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wBn36JiKyFrPUJ3Og--.2640S2;
	Tue, 15 Dec 2026 19:58:27 +0800 (CST)
Message-ID: <74cd6ac6-4e38-4155-96a8-d294ae129eb3@163.com>
Date: Tue, 15 Dec 2026 19:58:26 +0800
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
Subject: Re: [PATCH v4 6/8] ntfs: hold mrec_lock while a compressed write
 updates the mapping pairs
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org
References: <20261215-b4-ntfs-compress-fix-v4-0-e1a889d07151@proton.me>
 <20261215-b4-ntfs-compress-fix-v4-6-e1a889d07151@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261215-b4-ntfs-compress-fix-v4-6-e1a889d07151@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wBn36JiKyFrPUJ3Og--.2640S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGFWDXrW5WF1xXr4kJw1kKrg_yoWrAw4kpF
	ZI9rW2k397Xr9Fqwn7tw4q9w4Skw10g3yUuryrG3Way3s0qrn2gFyUtry8ZF48tryxJws5
	tF4DC3y7Zws0vrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uzc_hUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6QMG0GshK2OTjQAA3g



在 2026/12/15 09:12, Ernest Borowski via B4 Relay 写道:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> ntfs_write_cb() punches the old compression block, merges the new runs
> and writes the mapping pairs with only the runlist lock held. These
> steps change the MFT record and, when the mapping pairs need another
> extent record, replace the in-memory attribute list. mrec_lock protects
> both, and every other path that writes mapping pairs takes it before
> the runlist lock. ntfs_compress_write() takes it only later, to set
> the initialized size, and for a named stream it locks the mrec_lock
> of the stream's own inode instead of the base inode's, which protects
> nothing.
> 
> A lookup that holds mrec_lock can therefore run at the same time.
> ntfs_getxattr() walks base_ni->attr_list while ntfs_attrlist_entry_add()
> frees it, which KASAN reports as a use-after-free in ntfs_attr_lookup().
> Three processes calling getxattr() while a fourth rewrites a 4 MiB
> compressed file on a volume with 512-byte clusters and fragmented free
> space trigger it within 30 seconds.
> 
> Take the base inode's mrec_lock around these updates, and use
> it in ntfs_compress_write() as well. The folios of the compression block
> are already locked there, and mrec_lock nests inside the folio lock
> as it does on the iomap paths.
> 
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> ---
>   fs/ntfs/compress.c | 14 +++++++++++---
>   1 file changed, 11 insertions(+), 3 deletions(-)
> 
> diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
> index 76ff1ec7e4f..f7a9fd8633e 100644
> --- a/fs/ntfs/compress.c
> +++ b/fs/ntfs/compress.c
> @@ -1476,6 +1476,7 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
>   		int pages_per_cb, unsigned int page_offset,
>   		struct compress_context *ctx, struct ntfs_compress_workspace *ws)
>   {
> +	struct ntfs_inode *base_ni = ntfs_base_inode(ni);
>   	struct ntfs_volume *vol = ni->vol;
>   	char *outbuf = ws->outbuf, *pbuf;
>   	u32 compsz, p, insz = ni->itype.compressed.block_size;
> @@ -1553,7 +1554,9 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
>   		memset(&outbuf[compsz], 0, rounded - compsz);
>   		bio_size = rounded;
>   	} else if (allzeroes) {
> +		mutex_lock(&base_ni->mrec_lock);
>   		err = ntfs_non_resident_attr_punch_hole(ni, new_vcn, cb_clusters);
> +		mutex_unlock(&base_ni->mrec_lock);
>   		goto out;
>   	} else {
>   		ntfs_copy_cb(pages, pages_per_cb, page_offset, ws, insz);
> @@ -1573,14 +1576,18 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
>   		goto free_rlc;
>   
>   	/* Do not discard the old compression block until the new one is safe. */
> +	mutex_lock(&base_ni->mrec_lock);
>   	err = ntfs_non_resident_attr_punch_hole(ni, new_vcn, cb_clusters);
> -	if (err)
> +	if (err) {
> +		mutex_unlock(&base_ni->mrec_lock);
>   		goto free_rlc;
> +	}
>   
>   	down_write(&ni->runlist.lock);
>   	rl = ntfs_runlists_merge(&ni->runlist, rlc, 0, &new_rl_count);
>   	if (IS_ERR(rl)) {
>   		up_write(&ni->runlist.lock);
> +		mutex_unlock(&base_ni->mrec_lock);
>   		ntfs_error(vol->sb, "Failed to merge runlists");
>   		err = PTR_ERR(rl);
>   		goto free_rlc;
> @@ -1592,6 +1599,7 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
>   
>   	err = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
>   	up_write(&ni->runlist.lock);
> +	mutex_unlock(&base_ni->mrec_lock);
>   	if (err)
>   		err = -EIO;
>   	goto out;
> @@ -1715,9 +1723,9 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
>   
>   		err = ntfs_write_cb(ni, pos, pages, pages_per_cb, page_offset, ctx, &ws);
>   		if (!err && pos + copied > ni->initialized_size) {
> -			mutex_lock(&ni->mrec_lock);
> +			mutex_lock(&ntfs_base_inode(ni)->mrec_lock);
>   			err = ntfs_attr_set_initialized_size(ni, pos + copied);
> -			mutex_unlock(&ni->mrec_lock);
> +			mutex_unlock(&ntfs_base_inode(ni)->mrec_lock);
>   		}
>   
>   release_pages:
> 

Looks good to me, thanks.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>

