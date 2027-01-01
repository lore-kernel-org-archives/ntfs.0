Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798779514;
	b=lZZWIPGzwzVpE0/CZPOiMPntlckmHYQ9clB8uuw3Wb63dl/a0wCOq0wuevRAeKeYEmG2
	 W2HjbLghJkEGu4HgQuuFSlMe6W1M185vTSV/1HIuRFBChSZvJJB5G5j+O/dh6rWW1Qf/X
	 LZTHEjKY/SnpUOTLdPlLMRBlFRRtHgGwvS/qnMX/7EmsaP1XggeKWjbiXSnlxcRJINkLD
	 6YrA2SL5Ntp23A/E0Cepi/Lc3wEWrwFbUv0pcvqkEPY+RheySr5pKIx7mPByT93LjPcTl
	 pihVSMdLRdKsWWXKQAbrtwEuyfvZ5QQaIuF7itoF1/UmmsSoCpWFldiJQjOxqT3cxcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798779514;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=BH8N4AsIVkXasEc5CBP0eH/hq+hlGVEXaI46bBAyXQI=;
	b=FnbMcsZ3lpnnOtu155si525blxzI1JC2LsFU//NTHy0//s0FLiYdBm3jbTABVrm6kQ8U
	 EGxRSiwQYlUiytYdx6csEMIZz2R0k4IaHhqOB1xWunJ9/LO65LvGSurhTTI/558+WAsJT
	 eUNZ249KhOm+UHM6tepZE251Ndv/ffjxEiqH9cRBnEgHt06jgYPZCCCNpHkAK1p0R9rBU
	 ddbJpI3NrwNhE1AGt6nMotfNXPy5jaa+PhcVh7dx8OtlHUhDzD8GWdIeafGGCzj/3e0rD
	 s9m/pLm5bQpD3fUARf9rslNcpAAWA2ois9/DAmhoxqihG94+/3Y4kXhOYh76b4B2o0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pnHqlmMa;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C48606A31F
	for <ntfs@lists.linux.dev>; Fri,  1 Jan 2027 04:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5C48606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pnHqlmMa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=BH8N4AsIVkXasEc5CBP0eH/hq+hlGVEXaI46bBAyXQI=;
	b=pnHqlmMaKnxVmuW9OXz7FerI8o+T2goukHd8zH5iB7tisaaqfpKrufrmJWnH6X
	hw1byQUol2dwTBBNNwXwd7cHV8pHPYpMEcWEGLjpqIKt/nDDhMEZGmu4ichBJVqT
	90JTf+iQCau/WGvpWmpgT8lu9vtIx8e4pSArDh3Zj0qEo=
Received: from [IPV6:2409:8900:1fd7:d05e:a482:c103:eba6:e327] (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3f15nMjdro+PNSQ--.15882S2;
	Fri, 01 Jan 2027 12:58:17 +0800 (CST)
Message-ID: <af523781-f3d8-4215-b4f6-a892ff0b681e@163.com>
Date: Fri, 1 Jan 2027 12:58:15 +0800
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
Subject: Re: [PATCH v8 1/9] ntfs: keep metadata folio reads out of filesystem
 reclaim
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org,
 Baolin Liu <liubaolin@kylinos.cn>
References: <20261231-ntfs-metadata-folio-nofs-v8-0-03cc4734122a@proton.me>
 <20261231-ntfs-metadata-folio-nofs-v8-1-03cc4734122a@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261231-ntfs-metadata-folio-nofs-v8-1-03cc4734122a@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3f15nMjdro+PNSQ--.15882S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGFWDCw4xGw13tr4UCry3urg_yoW5KFyDpF
	ZxCas3KrZrGr17uwsakr4UAFWrW348WayUCr4xG3WSya4vg3Z3KFWv93WrZry8tFy8Jw1v
	q3W0yFW5W3WjqFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U24iUUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6QlPGms3MmmTjwAA3u



在 2027/1/1 03:21, Ernest Borowski via B4 Relay 写道:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> ntfs_read_metadata_folio() runs with an mrec_lock held, for example
> under map_mft_record(), but allocates the folio and the bio with
> __GFP_FS. Reclaim from such an allocation can evict an inode whose mft
> record is still dirty after a failed write, and ntfs_evict_big_inode()
> then takes the mrec_lock of that inode. lockdep reports this lock order
> as a possible deadlock.
> 
> Run the read in a memalloc_nofs_save() scope.
> 
> Fixes: 115380f9a2f9 ("ntfs: update mft operations")
> Cc: stable@vger.kernel.org
> Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> ---
>   fs/ntfs/aops.c | 44 +++++++++++++++++++++++++++++++-------------
>   1 file changed, 31 insertions(+), 13 deletions(-)
> 
> diff --git a/fs/ntfs/aops.c b/fs/ntfs/aops.c
> index b03d5f647e1..f8a3b993ab6 100644
> --- a/fs/ntfs/aops.c
> +++ b/fs/ntfs/aops.c
> @@ -7,6 +7,7 @@
>    * Copyright (c) 2025 LG Electronics Co., Ltd.
>    */
>   
> +#include <linux/sched/mm.h>
>   #include <linux/swap.h>
>   #include <linux/writeback.h>
>   
> @@ -311,19 +312,8 @@ static int ntfs_swap_activate(struct swap_info_struct *sis,
>   			ntfs_read_iomap_next);
>   }
>   
> -/**
> - * ntfs_read_metadata_folio - read a metadata folio, ignoring fatal signals
> - * @mapping:	address space of the metadata inode or block device
> - * @index:	page cache index to read
> - *
> - * Like read_mapping_folio(), but the wait for the read cannot be interrupted,
> - * so a fatal signal cannot fail a metadata read in the middle of an update.
> - * The caller must not hold the lock of the folio at @index.
> - *
> - * Return: the uptodate folio with a reference held, or an ERR_PTR().
> - */
> -struct folio *ntfs_read_metadata_folio(struct address_space *mapping,
> -				       pgoff_t index)
> +static struct folio *__ntfs_read_metadata_folio(struct address_space *mapping,
> +						pgoff_t index)
>   {
>   	struct folio *folio;
>   	int err;
> @@ -370,6 +360,34 @@ struct folio *ntfs_read_metadata_folio(struct address_space *mapping,
>   	return folio;
>   }
>   
> +/**
> + * ntfs_read_metadata_folio - read a metadata folio, ignoring fatal signals
> + * @mapping:	address space of the metadata inode or block device
> + * @index:	page cache index to read
> + *
> + * Like read_mapping_folio(), but the wait for the read cannot be interrupted,
> + * so a fatal signal cannot fail a metadata read in the middle of an update.
> + * The caller must not hold the lock of the folio at @index.
> + *
> + * Return: the uptodate folio with a reference held, or an ERR_PTR().
> + */
> +struct folio *ntfs_read_metadata_folio(struct address_space *mapping,
> +				       pgoff_t index)
> +{
> +	unsigned int nofs_flags;
> +	struct folio *folio;
> +
> +	/*
> +	 * Callers can hold an mrec_lock. Reclaim takes one when it evicts an
> +	 * inode whose mft record is still dirty, so keep the allocations of
> +	 * the read out of the filesystem.
> +	 */
> +	nofs_flags = memalloc_nofs_save();
> +	folio = __ntfs_read_metadata_folio(mapping, index);
> +	memalloc_nofs_restore(nofs_flags);
> +	return folio;
> +}
> +
>   const struct address_space_operations ntfs_aops = {
>   	.read_folio		= ntfs_read_folio,
>   	.readahead		= ntfs_readahead,
> 

Looks good to me, thanks.

Tested with v8: lockdep shows no edge between fs_reclaim and the
mrec_lock classes, with the directory read under 658 MiB of memory
pressure for 420 s.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>

