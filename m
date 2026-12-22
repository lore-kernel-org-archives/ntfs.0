Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797910609;
	b=NaXgSUM9zMhSJFMyfmPN+38/odXRm6YU5Rvqf1s6KrluKXFQX7c1QkGcSMmYXeUdaXv/
	 1eRTuTxp4bfmy5xh5GHjyG1aK5g50ezQP2+yN9Up6d5L6JTtQwNLP+9bfUv31ZB9AjMae
	 MvPrN0BFVXW9iD8kiYsQfB7WEHUjImW5nnvVpOO3Rcx6LK6BVwcmBg99NIT5FFgjSkkbJ
	 EjmZsrvhFQzSDteOQ9LpuE3vrCubPrnQn1zT2Z0Ue60njznUR6hB6r6rMEEWOvUphfGrI
	 81sSmtsvfQAwYIbJF1LVtLJyc8V2zTm4B3sUWnTKv4jNzIJjEZLJns0sZNVKW0O/JUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910609;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=7Jp2RXhUmKMgwwJF3qDdU9458TrHGstpEW5WOEPmmUE=;
	b=CTRAvEgAApgXPKHEYsjGPjXbZj8/q8Vxej0a/nLexQs+I1UWvVSI1IpCuibbJiyNz+4Y
	 8drn6URrmRfE9ggMDsl1uFe3XWC0cvmwYRPFkRPHKD2hJgn7fL4VW7Q0kwpLkRfAhIYHv
	 o9BCaAHDLLis2AKP+5zLMpGR1gP1Nw4T2rMOFEPo7CrPo9kJL5elrCGAHOmkoIv6/4j+B
	 t0WAS8MWxsKnMYCUpp4iSewxavSVSU7/nASi8ogkS76RWqUg8IfM2qLamj48Su3qh+fHx
	 Z7+Fr7vnjDHHYyoFIITPeU+rvtkpgLeRUDEqTUnj2VpxsdH0Rds27QNywe1prF9GJkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="ThOR4nn/";
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D05606A334
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 03:36:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18D05606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ThOR4nn/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=7Jp2RXhUmKMgwwJF3qDdU9458TrHGstpEW5WOEPmmUE=;
	b=ThOR4nn/S4N56k27fEyVPZmvKdRjASOE1vraWAhWQLdHXgL8DntRFLobh3hKu4
	KLvYLi6gjeBNKwnkm98RyBHDNedD4UUW1hrcjyTXRdXWTzJZHCNLGA1kHSBlSbD1
	db5Hzmmnr9t41a+QzG3eCWmcTB0Yu/zi/MK36WHlphb+Q=
Received: from [IPV6:2409:8951:626:808:ead6:bd66:a055:697d] (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgD3_yRH8Clrt2rVMQ--.4840S2;
	Tue, 22 Dec 2026 11:36:40 +0800 (CST)
Message-ID: <44ddc60c-d574-4b8c-8bec-5ea8d81c2437@163.com>
Date: Tue, 22 Dec 2026 11:36:39 +0800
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
Subject: Re: [PATCH v5 2/5] ntfs: keep attribute writes out of filesystem
 reclaim
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev
References: <20261221-ntfs-metadata-folio-nofs-v5-0-208eacbbb9fa@proton.me>
 <20261221-ntfs-metadata-folio-nofs-v5-2-208eacbbb9fa@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261221-ntfs-metadata-folio-nofs-v5-2-208eacbbb9fa@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PSgvCgD3_yRH8Clrt2rVMQ--.4840S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGFWfKFWDXr4UuFWxGw1xKrg_yoW5AF1xpa
	9FkF13G3yjq347Grna9F47ZF1Ygay8Gr4jvw17tw1fA3Wqqw17tFZYvw1jv3WxKrW8ArWj
	qr4jkF9xCr4jqrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UU8nrUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6QlzPmsp8EmeSgAA3C



在 2026/12/22 03:51, Ernest Borowski via B4 Relay 写道:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> ntfs_inode_attr_pwrite() allocates page cache folios with __GFP_FS, and
> most callers hold an mrec_lock. __ntfs_create() and __ntfs_link(),
> for example, hold the directory's mrec_lock while ntfs_ie_add() writes
> an index block. Reclaim can then take the mrec_lock of an inode that
> it evicts.
> 
> Run the write in a memalloc_nofs_save() scope.
> 
> Fixes: af0db57d4293 ("ntfs: update inode operations")
> Reported-by: Baolin Liu <liubaolin12138@163.com>
> Link: https://lore.kernel.org/all/377e2874-b139-4bb4-8b2b-fbaf2b4b3843@163.com/
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> ---
>   fs/ntfs/inode.c | 32 +++++++++++++++++++++++++++++++-
>   1 file changed, 31 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index e2618ef8426..2034954f45c 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c
> @@ -9,6 +9,7 @@
>   #include <linux/writeback.h>
>   #include <linux/seq_file.h>
>   #include <linux/mm.h>
> +#include <linux/sched/mm.h>
>   
>   #include "lcnalloc.h"
>   #include "time.h"
> @@ -4117,7 +4118,8 @@ static s64 __ntfs_inode_non_resident_attr_pwrite(struct inode *vi,
>   	return ret ? ret : written;
>   }
>   
> -s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool sync)
> +static s64 __ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count,
> +				    u8 *buf, bool sync)
>   {
>   	struct ntfs_inode *ni = NTFS_I(vi);
>   	struct ntfs_inode *base_ni = ni->ext.base_ntfs_ino;
> @@ -4221,6 +4223,34 @@ s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool s
>   	return ret;
>   }
>   
> +/**
> + * ntfs_inode_attr_pwrite - write to an attribute through its page cache
> + * @vi:		attribute inode to write to
> + * @pos:	byte offset in the attribute
> + * @count:	number of bytes to write
> + * @buf:	data to write
> + * @sync:	write the data back before returning
> + *
> + * Return: the number of bytes written, or a negative error code.
> + */
> +s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool sync)
> +{
> +	unsigned int nofs_flags;
> +	s64 ret;
> +
> +	/*
> +	 * Callers can hold the mrec_lock of the inode the attribute belongs
> +	 * to, for example of a directory while ntfs_ie_add() writes an index
> +	 * block. Reclaim takes an mrec_lock when it evicts an inode whose mft
> +	 * record is still dirty, so keep the page cache allocations of the
> +	 * write out of the filesystem.
> +	 */
> +	nofs_flags = memalloc_nofs_save();
> +	ret = __ntfs_inode_attr_pwrite(vi, pos, count, buf, sync);
> +	memalloc_nofs_restore(nofs_flags);
> +	return ret;
> +}
> +
>   struct folio *ntfs_get_locked_folio(struct address_space *mapping,
>   		pgoff_t index, pgoff_t end_index, struct file_ra_state *ra)
>   {
> 

Looks good to me, thanks.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>

