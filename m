Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379568;
	b=EaY4FSol2OUE/mZlaDDvrC2K7C54vjjPY/MnX0gL7oJ78zp4y6jprIBx5NvlZjd6wBpL
	 NKZF3DdEbDctMtRkruA4g3C0sIVfP/XZj239BGb0uoboj6Zf/jA9F839rT/KvFZjRHkUK
	 q/rxCSnCzkMwe6CDvRSys/3o0SGlwqQK/SvEmVS9qHCHx+LeuA5F7vGwVEY+KydYS9ESo
	 7DaShtjGqIXvVamY0JqMl1SJIHnb1TN2ZvHF3Tpd/sLJhUxx1/HTGUH0TVwkjCPZ07Fkk
	 wyM1Ms8KFaElDC/d0SRqolEgznGJPW66zcTMFDWfpTPgMx5Sxg4Vojcv9ohcuwmHJJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379568;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=qEDEGXstGc5MRVVhGAoI2WIin/LQwB5saFxH4WwSzw0=;
	b=xV1xFV6hVqXOcKFfPRtW2L8TWV7s0nhh8IAA9LR3Qx1FQLF/QlSdexre/8RNgkyd8T+l
	 ldqvrnuTQt1fg8xSUN95Mtfps54p1hDzbLMfctI+9fc1ww0TC6YiVT7DrT1eWv50sB6fO
	 hyrRRZZjLslF1+NytGgpa2yWB6wJoEBbW0H3CLXfsS4YTuGOkk4r5xpbCyrAV/qOMtK5H
	 APznUhe31ry3fMpnLFsZp6sjhECJLPzyQWQKyys4N5U/KjNArIoYeLgAyzWg+sMZ5ydz4
	 EM2fnucTouexxZPoqmHM8uXQ2GSafxseJnIIGiA24DZDca8IoKBYRpbqQandnnkESdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GsRQzCmB;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16691606A322
	for <ntfs@lists.linux.dev>; Fri,  4 Dec 2026 10:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16691606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GsRQzCmB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=qEDEGXstGc5MRVVhGAoI2WIin/LQwB5saFxH4WwSzw0=;
	b=GsRQzCmBb1k9A8eeUd8UlN0cwgs17ezIBNjcC3KRNfmeG4mSUbthjbNZsiGm3f
	jDGFIecysGhVO4JG2bgC+0LW2Xa/DJNlmLrmUMO9j/IBOpwOLw2J45ZxDm1vGIhZ
	EOvswpw9oY4UkiIdRgPtNLnhYUKwuP7KTI6JMo6M40+N8=
Received: from [IPV6:2409:8900:1fc7:c434:7504:5cc7:aed1:e845] (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3n3edkxJr99gcMg--.26146S2;
	Fri, 04 Dec 2026 18:19:11 +0800 (CST)
Message-ID: <e8077012-5b61-46f9-a434-6ea9d5f4f24f@163.com>
Date: Fri, 4 Dec 2026 18:19:09 +0800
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
Subject: Re: [PATCH 4/4] ntfs: treat compression blocks beyond EOF as sparse
To: Hyunchul Lee <hyc.lee@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Baolin Liu <liubaolin@kylinos.cn>, ntfs@lists.linux.dev,
 stable@vger.kernel.org
References: <20261204055442.3619912-1-hyc.lee@gmail.com>
 <20261204055442.3619912-4-hyc.lee@gmail.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261204055442.3619912-4-hyc.lee@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3n3edkxJr99gcMg--.26146S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cr1xtr1xXry5uFWxKF13XFb_yoW8WF47p3
	sIkFyrKrs5Xw1UWwsxKw4qga48G395JayUG348Xw12qFn8X3Z3KryUKwn7WrWxArZ7ZFZ2
	qF4DWFW7WF45A3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRaNtfUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6QBsN2sSk6AVFwAA36



在 2026/12/4 13:54, Hyunchul Lee 写道:
> nr_cbs is derived from the page range and ignores i_size, while a
> compressed file is only allocated up to round_up(i_size, cb_size).
> 
> The runlist walk for such a block reaches the LCN_ENOENT terminator
> and the read fails with -EIO. Every compressed file whose
> round_up(i_size, cb_size) is not a multiple of PAGE_SIZE fails to read
> its last page whenever PAGE_SIZE > cb_size.
> 
> Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
> ---
>   fs/ntfs/compress.c | 12 ++++++++++--
>   1 file changed, 10 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
> index b3fb72761c6b..375c49949ce1 100644
> --- a/fs/ntfs/compress.c
> +++ b/fs/ntfs/compress.c
> @@ -609,8 +609,15 @@ int ntfs_read_compressed_block(struct folio *folio)
>   	cb_end = cb + cb_size;
>   
>   	rl = NULL;
> -	for (vcn = start_vcn, start_vcn += cb_clusters; vcn < start_vcn;
> -			vcn++) {
> +	vcn = start_vcn;
> +	start_vcn += cb_clusters;
> +	/*
> +	 * A cb starting at or after EOF may be unallocated, so treat it
> +	 * as sparse rather than failing the runlist lookup below.
> +	 */
> +	if (ntfs_cluster_to_bytes(vol, vcn) >= i_size)
> +		goto sparse_cb;
> +	for (; vcn < start_vcn; vcn++) {
>   		bool is_retry = false;
>   
>   		if (!rl) {
> @@ -669,6 +676,7 @@ int ntfs_read_compressed_block(struct folio *folio)
>   		cb_pos += vol->cluster_size;
>   	}
>   
> +sparse_cb:
>   	/* Release the lock if we took it. */
>   	if (rl)
>   		up_read(&ni->runlist.lock);

Looks good to me.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>

