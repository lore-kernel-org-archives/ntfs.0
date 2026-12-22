Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797910592;
	b=YLsFTBrvCNofiI/vdV34lLFZfgaXIFjSJcSnRdrx+bix4IsxhisMrus7Flu5eNQHfhca
	 D4gDWUN+RLU7Iqrb79ITXQVcxRvq6RKC0hOT9N2/f9tGx+fIbR4B+r6Mz/cOfSnV4CHDh
	 /cIICY6+Ow6q7rBisem+3YeUs1ceKRDGQ+gmzTByHwLVX2EhDHCqp2UorC+5i0Qi8779K
	 3qcPEmUmkZwa3rPcpDMcH1NpKliAi1teoffDlkt8SumEwT3lVqcPuo9ciDobIutjwL09L
	 mNJvJV2V7Vp3VDOGqah5oMCT62v5mUj7/d94x0DC2h/1jkZtcrL8CFZMYyzyPdg8qBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910592;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=JlOAIvopiQcxF0ByH83AqjolmZrN5D2p6+v1lUzEXb8=;
	b=zadK2NWmY+ap4G7sKNwmZRcizs+kr3rQ7PBNo+M2T3ytuWw9Pd49L2XPMs/23FuNHjDY
	 lAKjmt0wxNhDMqlV0MFZxlBfuGHrmpFliLRqAjV3rk0EENXsp858xUGcvvQT6PrY3aVJh
	 Rc3YWgOfxXd8JJEjBl8RaGnZ7abhIWbERaAmdsZ/K4aqKSsC+v+51I8373ECr9etF661p
	 TIlBN59gPNaRqoBra058crpWER3zfQnfA/QVQl+u0gAuP7G6beaWsPuPyGG6VzPK95x03
	 voHg+QMQDqn4diGUQmh1J1W2Zs/nSAJN6MWQeeGcg2HMHm15eGgjlhM/iSJH0QQ9lEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=a8lvdvet;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FD82606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 03:36:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FD82606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=a8lvdvet
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=JlOAIvopiQcxF0ByH83AqjolmZrN5D2p6+v1lUzEXb8=;
	b=a8lvdvetGg9vrZ6GjhrvdqsSUmwaGHJzjqtOmBum7pg5I+jQjQ9Y4zO+hKkkDR
	5hOYU8TPTMcheJwcCGg4n8xqpurpMh1TFir/QXurfV8MhS/0K9gn0PQwkESwmKqv
	At3sqe74fdbLydqqWI8YS9SxJpsDaisNLW5no2K4jnKFw=
Received: from [IPV6:2409:8951:626:808:ead6:bd66:a055:697d] (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wB3fxMz8Clrq1K2QQ--.60401S2;
	Tue, 22 Dec 2026 11:36:20 +0800 (CST)
Message-ID: <e6a094ee-d9dc-47db-90be-929b42d87325@163.com>
Date: Tue, 22 Dec 2026 11:36:19 +0800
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
Subject: Re: [PATCH v5 1/5] ntfs: keep metadata folio reads out of filesystem
 reclaim
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev
References: <20261221-ntfs-metadata-folio-nofs-v5-0-208eacbbb9fa@proton.me>
 <20261221-ntfs-metadata-folio-nofs-v5-1-208eacbbb9fa@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261221-ntfs-metadata-folio-nofs-v5-1-208eacbbb9fa@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wB3fxMz8Clrq1K2QQ--.60401S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGFWDCw4xGw13tr4UWF4fuFg_yoW5Zw13pF
	ZxCas3trZrGw17uwsayr4UJrWFg348Wa1UCr4xG3WSya4DK3Z3KFWvk3WrZry0yFykJw1v
	q3W0yFW5W3WYqFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UjFAXUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6hRuOWsp8DSxZQAA37



在 2026/12/22 03:51, Ernest Borowski via B4 Relay 写道:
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
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> ---
>   fs/ntfs/aops.c | 44 +++++++++++++++++++++++++++++++-------------
>   1 file changed, 31 insertions(+), 13 deletions(-)
> 
> diff --git a/fs/ntfs/aops.c b/fs/ntfs/aops.c
> index d0d1a8402bc..6050d8ef7e3 100644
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
> @@ -305,19 +306,8 @@ static int ntfs_swap_activate(struct swap_info_struct *sis,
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
> @@ -364,6 +354,34 @@ struct folio *ntfs_read_metadata_folio(struct address_space *mapping,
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

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>

