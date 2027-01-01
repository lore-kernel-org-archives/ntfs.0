Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798779643;
	b=LXsQPlytDE9BZbT0IiofArfF99oC7YtX4T+dSpTipfG9PIE9GnXUnOILoTbgaxZw15YQ
	 shwipxQ/gfKfWqRNJw0iefTaSO2TLQNb8pbXNKwkyQjjhj5PgBYQU7NoadRbSZ9nWQPud
	 6EfHfCRQETkzGD4xGMvOhv9VSma8o7nsHBmQ54xrAF1AfObMvusoq6sOyi/lA2Q9pNWGK
	 Hw8t9JjQYoaSeP6sPIQdPZu9US1FE+hj7iPeNl6U9O0LHT1WAYov0TraN8gZ+CAH48KCn
	 S/3IST+Mjwo+CKX8HqmoLOLiG7dxntMIQ46z8x5W4EwlnJh4S6foNkIl+GmV2qCCmCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798779643;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=w8Td72G2ABxPtOEHeUYS6ludtwCdib8P99cTfatgLWE=;
	b=U3oKihSIDub8QGo+hl35UAx9yIStugsxccwLudLqCSknBJuOXAfS/RVgP31TNlyRlGkw
	 3HM9YEIklFczpDd9FIvORiCU2gQRO7WsgoMejgXKW5YGOrV7N/Xh4GZWV8SUpH2t/oCQb
	 43HV+5wP2Yi9GPW4+c9jJgKAVCCpxjRrBS3w0lZHd8hDy/9g2bvYvXCyYIhFh8E53VfIx
	 uXTzxa+TMxAsl8IGoV4HsNLb/OvskKsal12TLOJyMVi7y3DIyalh8VcOEC43fnnyXa2a+
	 Kz7/9rsBoJ3Mx/FuHSHl/S0x1/D3YhtF10WKRwmVHPeJj+Z6UhNDYBy8Id80IbS6Vmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WI+g9kfS;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBE1E606A31F
	for <ntfs@lists.linux.dev>; Fri,  1 Jan 2027 05:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBE1E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WI+g9kfS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=w8Td72G2ABxPtOEHeUYS6ludtwCdib8P99cTfatgLWE=;
	b=WI+g9kfSmbcCKrMSDnNbV2c+7CWfTr5eNdxNvnbM7wCsP41ltPyZFiy1OVh2xx
	eVhVHRsaA7pHcm8B71h5+T1IoTPRT7ZvCTigrAvT7paGFrPbhG3Slgr+h4hcahbM
	sHiUTZVHjm4FJBSWeevRa6OMSjgZQ7XKs4qEWcXLLw5i0=
Received: from [IPV6:2409:8900:1fd7:d05e:a482:c103:eba6:e327] (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD3_6DoMjdr86YmRw--.36243S2;
	Fri, 01 Jan 2027 13:00:25 +0800 (CST)
Message-ID: <95da2cec-d843-405f-b938-746574c05d32@163.com>
Date: Fri, 1 Jan 2027 13:00:24 +0800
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
Subject: Re: [PATCH v8 4/9] ntfs: do not end readdir early when the next entry
 was deleted
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev
References: <20261231-ntfs-metadata-folio-nofs-v8-0-03cc4734122a@proton.me>
 <20261231-ntfs-metadata-folio-nofs-v8-4-03cc4734122a@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261231-ntfs-metadata-folio-nofs-v8-4-03cc4734122a@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3_6DoMjdr86YmRw--.36243S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGFW3urWkuF4UGrWrCrykZrb_yoWrGw1rpF
	ZxGF95taykGr17AFna9F1YvF15uwn7KryUKw1UCr1Sywnav3W8KFy0yr10gF1IgrWfAw4Y
	qa1DtF45Ca1DZrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uj0PhUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6QlvOms3Mumf2wAA32



在 2027/1/1 03:21, Ernest Borowski via B4 Relay 写道:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> When the user buffer is full, ntfs_readdir() saves the key of the next
> entry for the next call. If that entry is deleted in between, the lookup
> returns -ENOENT, which ntfs_readdir() takes for the end
> of the directory. In a test with 3002 names, getdents64() returned only
> 17 of them.
> 
> On -ENOENT, ntfs_index_lookup() leaves the context at the entry after
> the missing key, or at the end of an index block. Continue from there.
> ntfs_index_next() needs the position of that entry in parent_pos,
> so record it in ntfs_ie_lookup().
> 
> In a damaged index, that entry can be one that was already returned, and
> the listing would never end. So log an error and end it when the key
> to save does not sort after the key that the call started from.
> 
> Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> ---
>   fs/ntfs/dir.c   | 38 ++++++++++++++++++++++++++++++++++++--
>   fs/ntfs/index.c |  1 +
>   2 files changed, 37 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
> index 35dd60b26af..6106ca72721 100644
> --- a/fs/ntfs/dir.c
> +++ b/fs/ntfs/dir.c
> @@ -11,6 +11,7 @@
>   #include <linux/sched/mm.h>
>   #include <linux/string.h>
>   
> +#include "collate.h"
>   #include "dir.h"
>   #include "mft.h"
>   #include "ntfs.h"
> @@ -832,8 +833,21 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
>   		err = ntfs_index_lookup(private->key,
>   					le16_to_cpu(private->key_length),
>   					ictx);
> -		if (!err) {
> +		if (!err || err == -ENOENT) {
>   			next = ictx->entry;
> +			/*
> +			 * If the entry was deleted after the previous call,
> +			 * this is the one that followed it, or the end of
> +			 * an index block.
> +			 */
> +			if (next->flags & INDEX_ENTRY_END) {
> +				next = ntfs_index_next(next, ictx);
> +				if (IS_ERR_OR_NULL(next)) {
> +					err = next ? PTR_ERR(next) : -ENOENT;
> +					goto out;
> +				}
> +			}
> +			err = 0;
>   			/*
>   			 * Update ie_pos with private->curr_pos
>   			 * to make next d_off of dirent correct.
> @@ -999,11 +1013,31 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
>   		/* Submit the name to the filldir callback. */
>   		err = ntfs_filldir(vol, ndir, NULL, next, name, actor);
>   		if (err) {
> +			private = file->private_data;
> +			/*
> +			 * In a damaged index this key may not sort after the
> +			 * one that this call started from. Looking it up would
> +			 * then return the same names again, forever.
> +			 */
> +			if (private->key) {
> +				int rc = ntfs_collate(vol, COLLATION_FILE_NAME,
> +						      private->key,
> +						      le16_to_cpu(private->key_length),
> +						      &next->key,
> +						      le16_to_cpu(next->key_length));
> +
> +				if (rc > 0 || (!rc && ie_pos > private->curr_pos)) {
> +					ntfs_error(sb,
> +						   "Index of directory inode %llu is not sorted.",
> +						   ndir->mft_no);
> +					err = 0;
> +					break;
> +				}
> +			}
>   			/*
>   			 * Store index key value to file private_data to start
>   			 * from current index offset on next round.
>   			 */
> -			private = file->private_data;
>   			kfree(private->key);
>   			private->key = kmemdup(&next->key.file_name,
>   					le16_to_cpu(next->key_length),
> diff --git a/fs/ntfs/index.c b/fs/ntfs/index.c
> index 4edfa02fbfd..a294fb3491b 100644
> --- a/fs/ntfs/index.c
> +++ b/fs/ntfs/index.c
> @@ -800,6 +800,7 @@ static int ntfs_ie_lookup(const void *key, const u32 key_len,
>   	if (!(ie->flags & INDEX_ENTRY_NODE)) {
>   		ntfs_debug("Index entry wasn't found.\n");
>   		*ie_out = ie;
> +		icx->parent_pos[icx->pindex] = item;
>   		return -ENOENT;
>   	}
>   
> 

Looks good to me, thanks.

Tested with v8: the unsorted-index directory gives ". ..", "b c" and
then stops, and the 20000-file directory gives 20013 entries with no
duplicates and nothing missing.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>

