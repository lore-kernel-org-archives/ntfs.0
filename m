Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798879039;
	b=2q9dfb0JkiAFaX7zNXuEq1+C46lZM5G+fg/Cbkg4K6CaMmyEb5cvfziUzuEbgbMUcJTP
	 0mRpbJ7AlnN449YzoVL4QQYiDtkkaTK3v7PTQGQ5qU9jbAMzxdA4U4NKjXrH3q/IdEKys
	 vGj77bkEQsAIvIw8Fcy0pUXNp1ulZ2B9q5l7+Xaae8rUTIN40m4h9828eziNzBwmGS4jC
	 DkTiXGJHcnnXnfxHoWpDX5A6f2atSvGzFiDdSywvoKaa7zU3uoaGB29LRwAG9/Yu5ck0Q
	 ac+Jfy4rH7ahAjAj2o3zoiV97ZGNyLFj4ZKWQkP7UcU4cIADnQcgGD5BsadAwiQYEyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798879039;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=2gWY2WMqCyUBnHCTv2/rHQ40n2H7aNYClo46dV4b77g=;
	b=Vpgee2ULIUqCMEGyJY2AAZwTPEUruSyjVF9tH7d18kfpfLGlYns/P8rWx5YzBPRuMPcu
	 8sN5UlNljQVjIf1N/BZ4z5DxyrSHihK+GSOAsZh5DM6uq4auyqAj49lfwAhvzE30BlRmH
	 SXiiRVsVtraxftMYHjnAeanPa7J1oALo8+vM11LfMgXA8AcbCXgMFNlFsaCAVM1uCY5lB
	 8jL+MUfaYnZqkkdPuWkKieB896+Ba4HsAeThxN2P0y9JFxmpKnFKLaWGu1HfcH8+NfkqU
	 TrUjP5XoNbhBMABshNpOKAxyiZjDzPgXtKRjjLP4liT66rg6SKiPHCdsO7OwckOefiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FCS8x9Qx;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 644DB606A31F
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 08:37:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 644DB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FCS8x9Qx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=2gWY2WMqCyUBnHCTv2/rHQ40n2H7aNYClo46dV4b77g=;
	b=FCS8x9QxfY1ZEWiweLg+vceTEXukz2gELSfSBCfoz/0B0Kr69sGoTRt0OZambV
	g4cuFw2CCLekF07xZsQZFDzVmLBwfFaIAFm9HkkKBj4d++oMDLv3kSBNsXnvMrcJ
	tpSsI24WUf/gnyeQvrsDbeYgNc1wzHpBy7G2icWRCqyQs=
Received: from [IPV6:2409:8900:1fd7:d05e:9270:2749:f491:97da] (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3v14vtzhrQ2bqSw--.8456S2;
	Sat, 02 Jan 2027 16:37:04 +0800 (CST)
Message-ID: <b2fa2ba2-5ce1-4e4c-842d-1d8af5a95c9f@163.com>
Date: Sat, 2 Jan 2027 16:37:03 +0800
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
Subject: Re: [PATCH v2] ntfs: mark MFT record dirty after root index
 truncation
To: =?UTF-8?Q?Og=C3=BCn_Mert?= <ogunm61@gmail.com>, linkinjeon@kernel.org
Cc: hyc.lee@gmail.com, ntfs@lists.linux.dev
References: <20270102060646.8626-1-ogunm61@gmail.com>
 <20270102063101.13941-1-ogunm61@gmail.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20270102063101.13941-1-ogunm61@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3v14vtzhrQ2bqSw--.8456S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZF4UCFykGw1UAryxtFyDtrb_yoW8AFy7pr
	ZrCFn2kw4kJr17CFs3KF47KFWI9ws7K3yUGrWUCw17W393Xr18JF109r1rXwn7trWfC34r
	JF4qvrZxJa1jvaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UjYLPUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6RHirWs4tzH4pgAA38



在 2027/1/2 14:31, Ogün Mert 写道:
> When ntfs_index_rm_node() replaces an entry in the resident
> $INDEX_ROOT and the size does not change, the truncate path can
> return without marking the MFT record dirty, so the replacement
> may never reach disk. This leaves a stale entry in the root.
> 
> Mark the record dirty after a successful truncation.
> 
> Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
> Signed-off-by: Ogün Mert <ogunm61@gmail.com>
> ---
> Changes since v1:
> - Add the Fixes trailer suggested by the Sashiko review.
> 
>   fs/ntfs/index.c | 7 +++++--
>   1 file changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/ntfs/index.c b/fs/ntfs/index.c
> index f80cd42ed..3c5b8f5bb 100644
> --- a/fs/ntfs/index.c
> +++ b/fs/ntfs/index.c
> @@ -2112,10 +2112,13 @@ static int ntfs_index_rm_node(struct ntfs_index_context *icx)
>   	ntfs_ie_delete(ih, entry);
>   	ntfs_ie_insert(ih, ie, entry);
>   
> -	if (icx->is_in_root)
> +	if (icx->is_in_root) {
>   		ret = ntfs_ir_truncate(icx, new_size);
> -	else
> +		if (!ret)
> +			mark_mft_record_dirty(icx->actx->ntfs_ino);
> +	} else {
>   		ret = ntfs_icx_ib_write(icx);
> +	}
>   	if (ret)
>   		goto out2;
>   

Hi Ogün,
    The stale entry described in the commit message does not occur
through the current callers: ntfs_index_remove(),
ntfs_delete_reparse_index() and ntfs_delete_object_id_index() all
call mark_mft_record_dirty() as soon as ntfs_index_rm() returns.  On
22555a08b765, deleting the file whose entry is the node entry in the
$INDEX_ROOT of a directory with 900 files leaves the replacement on
disk right after sync().

    Marking the record here as well does no harm, and I am fine with the 
patch going in as it is.

Thanks,
Baolin

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>

