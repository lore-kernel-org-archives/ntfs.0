Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885336;
	b=zgoG1e6g7hHw1erwHPMoTjXdBt0k7bLlem87OnT5pvoLu1tbTGFg7thA5usgjMl8ZO5v
	 CZ1yQ8BnRLfltrrCVjYCaTl2YPyaL4hTXn5Fow9ycKgFDmMhSIP5rXUgt8Df2JOuhHyho
	 gBheJVKlO6AzAzdnRUveO/A7RFPSXVlYlXKs/1q9ty3ZRtksffRCp0VVNzY2x6oWGVPhk
	 YzNfuuKKMZYPY6SYzL2WxViwBXveFmdN6pJ3ZqnLSuZuDpATYLjGcfayT7lohrLiHswek
	 6jP7myz9wpMYhFQD3SeppWi+yF8QjsOMIQoG1Dadb/IcMD6aOzv3R9eeNiwNEQ8iffQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885336;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=NII+mjv548yyFU8W6GQyU9AiON/L3eiSP22AgXmk3xg=;
	b=cZBLiLmZRQYpyCvwGuK+MR1KcgQD1DpfnhBuFT0PhtcSfG4xlWPmpYSJ2IyIL2NV3s7T
	 Ej8tl84vbmkbTbbAvvPvLdAFcYm8Kc1tm+LfI5hvB6uMWJ8t0qz/NuVwGqugu1Q/hcEDi
	 bxXW+Ud+eaxIDat7RZRpt/ijjzxf6boqAHblUrf6YGN18Pfn2qGebMVXQfbbXpHKcLoJZ
	 uDwSnOVMCEws5OOOKFw5PKrsuWTJCC/CuymGKbilS3rFe9BjNmuQi52ij+f+QYxHDeS+c
	 y72WyeWukP/xRf/Aix0NrBSONaGSHbnd920d+lOzpacqRxtJPWT63URROYwHKchcebg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=D9Xpb5Lj;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E49BB606A31A
	for <ntfs@lists.linux.dev>; Thu, 10 Dec 2026 06:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E49BB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=D9Xpb5Lj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=NII+mjv548yyFU8W6GQyU9AiON/L3eiSP22AgXmk3xg=;
	b=D9Xpb5Lja2v/qfggq9xBrvfSPfXvMMJkPXfjjrMJNZI20p3XmBoAHC67rgotap
	/XADC/zNjSOrwglhbMCY6nwZuRxB/oTfktIsO8RSbqyDABXre7beDo4Dxoidal5i
	SY1CoEvs+xtjzywku5VnW0XbPV6f4RfRtn9qqtTHHP1WU=
Received: from [IPV6:2409:8900:1a97:b353:97a9:b93e:fd44:f2e] (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3n6lCSxprjT_+Ng--.50198S2;
	Thu, 10 Dec 2026 14:48:36 +0800 (CST)
Message-ID: <377e2874-b139-4bb4-8b2b-fbaf2b4b3843@163.com>
Date: Thu, 10 Dec 2026 14:48:34 +0800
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
Subject: Re: [PATCH] ntfs: keep metadata folio reads out of filesystem reclaim
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev
References: <20261209-ntfs-metadata-folio-nofs-v1-1-999c43d64dc7@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261209-ntfs-metadata-folio-nofs-v1-1-999c43d64dc7@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3n6lCSxprjT_+Ng--.50198S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxKr1UtF43Zw4DuFW5KFy8Xwb_yoW7CFWkpF
	ZxCF93K3yqgw17ursaqw4UJF4ru348Ga1UCr4xG3WSy3WqgF1fKFWv93WrZFy0yrZ5Gw4q
	q3Wjya98W3WDXFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UjYLPUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6QRFEGsaS0SIMAAA3+

Hi Ernest,
    The scope itself looks fine to me, it covers both the folio and the bio.
One thing I noticed while testing it, though, see my comment below.

在 2026/12/10 02:39, Ernest Borowski via B4 Relay 写道:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> ntfs_read_metadata_folio() allocates the page cache folio with the gfp
> mask of the mapping, which allows __GFP_FS, and ->read_folio() allocates
> its bio the same way. Callers hold an inode's mrec_lock across the read,
> for example __ntfs_write_inode() through map_mft_record(). Reclaim from
> such an allocation can evict an unused inode, and when that inode's mft
> record is still dirty after a failed write, ntfs_evict_big_inode()
> commits it and takes its mrec_lock inside reclaim. The lock is then
> taken both inside reclaim and around an allocation that can enter
> reclaim, an order that lockdep reports as a possible deadlock.
> 
> Run the whole read in a memalloc_nofs_save() scope, so that reclaim from
> its allocations does not enter the filesystem.

One thing I noticed while testing this:
    the metadata read does not seem to be the only allocation that can
enter the filesystem while an mrec_lock is held.
    I compared /proc/lockdep on a lockdep kernel before and after
this patch, after creating 40 files and fsyncing one of them.
    Before the patch, &ni->mrec_lock, &ni->mrec_lock/1 and
&attr_inode_mrec_lock_class all depend on fs_reclaim.
    With the patch the &ni->mrec_lock/1 one is gone and the other two are
still there, so I think the report can still come up through them.

I did not manage to get the exact stacks for those two, but from reading
the code these look like candidates:
- ntfs_readdir() does kmemdup(GFP_KERNEL) for the saved key with
   mrec_lock held.
- ntfs_setxattr() for system.ntfs_attrib holds mrec_lock across
   ntfs_new_attr_flags(), which can go through 
ntfs_attr_make_non_resident()
and allocate folio 0 with the mapping gfp mask.
- ntfs_iget() and ntfs_index_iget() are called under mrec_lock, for
   example in ntfs_inode_sync_filename().  If the inode is not cached 
that is an alloc_inode() with GFP_KERNEL.

    Do you think it would make sense to add patches for these and send
them in the same series as this one, so that they get fixed together?
    Welcome your thoughts and look forward to your feedback.

Thanks,
Baolin

> 
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> ---
> There is no reproducer. Lockdep reports the order only after reclaim has
> evicted an inode whose mft record write failed. Any metadata read that
> allocates a folio under an mrec_lock records the other half.
> 
> The reproducers in https://github.com/xerrni/linux-ntfs give the same
> results on a lockdep kernel with and without the patch.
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
> ---
> base-commit: dfefdcb22d581ba4606caf43720efbca72d6dd59
> change-id: 20261208-ntfs-metadata-folio-nofs-00f191553745
> 
> Best regards,
> --
> Ernest Borowski <ernest.borowski.git@proton.me>

