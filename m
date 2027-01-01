Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798779722;
	b=OuZ9ji9SmwWRtMA3ix54nXwNgDUNh0qzuyeQsvYidy+1ilcimdd014rHDziNMcwOrcwB
	 xnEAkRdl+Db0Rcc1lwlXxWbhN/I2V6fkhL97hbe5d8hKZvUQ9u/tzo2vo4zQsezzqFf+V
	 xMaQkG7YcL3wrU9+3ewuopq3v2QiZPWKPEq2iF/D3GxO7fWemXv09+BVjiEhFZCr0BjcF
	 vHnWoH4PZVe8YAz5B/+sYVmZEqe9VmUdjyq87GiPlWNzr75sCMguYbVa+fU58V78JFEzX
	 uPD+8Miz/zs34GyE2/rtGNIUvtcIet52ZPPBRm96vHOxTVRiydcEihmtftNfJyVpHYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798779722;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=stz+zwnpWjbjOGFOaCKBNyzik/dJGnUbTiR0AnDHkYY=;
	b=oXE6wGj3x23UlikYnEwEyOAl4AbpWZUQBMCmR2g5eB5rWXGFm3fQeNUSpmuOBVWSCQJd
	 Jci8Zsuw+Qo8j1ntUrfZP3KFjskbVM5PPoGZZbkjn2JuIPneZHr5+1zlcdXwEoh4xJFgI
	 s5L/5NnacBpWYhT+MOrIgx9+S1nz8CVVvLGws1TpLEWDjs5GID2+e7J8Ncw8IPAiDm0wG
	 tsmTP3sLJ3KOWCuhEbme9+eGsGVp4yo6WZU59zI+YK1UM3FWUdhKt/cBm2BC3T6vo4L5t
	 QxDDhFKiQqLdhTGhprYxjYHvZvhwIy5uBQg/nBLydligjD+yqZT75jlfuK9xw+aP6Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GXvWlo1O;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF324606A31F
	for <ntfs@lists.linux.dev>; Fri,  1 Jan 2027 05:02:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF324606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GXvWlo1O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=stz+zwnpWjbjOGFOaCKBNyzik/dJGnUbTiR0AnDHkYY=;
	b=GXvWlo1OsUbos8sPFo3BJ+QawHhJkWrSH76fpnSYXYG7GaoHRhI1TwvCqlCcoG
	3ga6wfn+kPCyEbPamrn0pTdeOZ2y4gf27FgDeTtgF6PcRPIHfQlqZO+SSS5TkOwf
	VoPVetpiFhVpaFhSNrTbzsiWNR6fFkaVhUAXKvQmMuAy8=
Received: from [IPV6:2409:8900:1fd7:d05e:a482:c103:eba6:e327] (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgCnV089MzdrfzpVPQ--.36508S2;
	Fri, 01 Jan 2027 13:01:50 +0800 (CST)
Message-ID: <09bb52e6-61d3-4339-85e9-7f7bcddff774@163.com>
Date: Fri, 1 Jan 2027 13:01:49 +0800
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
Subject: Re: [PATCH v8 7/9] ntfs: keep the error when an index block cannot be
 read
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev
References: <20261231-ntfs-metadata-folio-nofs-v8-0-03cc4734122a@proton.me>
 <20261231-ntfs-metadata-folio-nofs-v8-7-03cc4734122a@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261231-ntfs-metadata-folio-nofs-v8-7-03cc4734122a@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PigvCgCnV089MzdrfzpVPQ--.36508S2
X-Coremail-Antispam: 1Uf129KBjvJXoWfGF1xuF17Ww48Xw1DZw48Xrb_yoWkKFy3pF
	W7JryfKayFqr12vFn3tFn8tF1a9w10grWDKrWDGw4fGas2qw1xtF10qr1F9FySyrZ5C3y3
	JF45tw4UCayUXr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UUPEhUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6h6ET2s3Mz4rUwAA3W



在 2027/1/1 03:21, Ernest Borowski via B4 Relay 写道:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> The index code turns some errors into others. When readdir runs out
> of memory while it reads a block, looks up $INDEX_ROOT or opens
> $INDEX_ALLOCATION, it gets -EIO or -EINVAL, and an index that is too
> deep gives -EOPNOTSUPP. Since the previous patch, readdir returns them
> to user space. Without commit befa16242b8f ("ntfs: validate index entry
> node flags and VCN bounds"), a child pointer in a leaf also gives
> -EAGAIN, which means "descend" between two functions there.
> 
> For these cases, return -ENOMEM when there is no memory, and -EIO
> for a damaged index.
> 
> Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> ---
>   fs/ntfs/dir.c   |   6 +--
>   fs/ntfs/index.c | 125 ++++++++++++++++++++++++++++++--------------------------
>   fs/ntfs/index.h |   2 +-
>   3 files changed, 69 insertions(+), 64 deletions(-)
> 
> diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
> index 10e9d7aa846..f397f8b485b 100644
> --- a/fs/ntfs/dir.c
> +++ b/fs/ntfs/dir.c
> @@ -905,11 +905,9 @@ static int ntfs_readdir_fill(struct file *file, const struct dir_context *actor,
>   			le32_to_cpu(ir->index.entries_offset));
>   
>   	if (next->flags & INDEX_ENTRY_NODE) {
> -		ictx->ia_ni = ntfs_ia_open(ictx, ictx->idx_ni);
> -		if (!ictx->ia_ni) {
> -			err = -EINVAL;
> +		err = ntfs_ia_open(ictx);
> +		if (err)
>   			goto out;
> -		}
>   
>   		err = ntfs_ia_blocks_readahead(ictx->ia_ni, actor->pos);
>   		if (err)
> diff --git a/fs/ntfs/index.c b/fs/ntfs/index.c
> index 394e5c31609..9cdb262a6aa 100644
> --- a/fs/ntfs/index.c
> +++ b/fs/ntfs/index.c
> @@ -109,9 +109,10 @@ static s64 ntfs_ib_pos_to_vcn(struct ntfs_index_context *icx, s64 pos)
>   static int ntfs_icx_ia_ensure(struct ntfs_index_context *icx)
>   {
>   	if (!icx->ia_ni) {
> -		icx->ia_ni = ntfs_ia_open(icx, icx->idx_ni);
> -		if (!icx->ia_ni)
> -			return -EIO;
> +		int err = ntfs_ia_open(icx);
> +
> +		if (err)
> +			return err;
>   	}
>   	/* Without $INDEX_ALLOCATION the index inode is an empty resident stub. */
>   	if (!NInoNonResident(icx->ia_ni))
> @@ -658,39 +659,43 @@ int ntfs_index_root_inconsistent(struct ntfs_volume *vol,
>   					      inum);
>   }
>   
> +/* Return the index root, ERR_PTR(-ENOMEM), or ERR_PTR(-EIO). */
>   static struct index_root *ntfs_ir_lookup(struct ntfs_inode *ni, __le16 *name,
>   		u32 name_len, struct ntfs_attr_search_ctx **ctx)
>   {
>   	struct attr_record *a;
> -	struct index_root *ir = NULL;
> +	int err;
>   
>   	ntfs_debug("Entering\n");
>   	*ctx = ntfs_attr_get_search_ctx(ni, NULL);
>   	if (IS_ERR(*ctx)) {
>   		ntfs_error(ni->vol->sb, "%s, Failed to get search context", __func__);
> +		err = PTR_ERR(*ctx) == -ENOMEM ? -ENOMEM : -EIO;
>   		*ctx = NULL;
> -		return NULL;
> +		return ERR_PTR(err);
>   	}
>   
> -	if (ntfs_attr_lookup(AT_INDEX_ROOT, name, name_len, CASE_SENSITIVE,
> -				0, NULL, 0, *ctx)) {
> +	err = ntfs_attr_lookup(AT_INDEX_ROOT, name, name_len, CASE_SENSITIVE,
> +			       0, NULL, 0, *ctx);
> +	if (err) {
>   		ntfs_error(ni->vol->sb, "Failed to lookup $INDEX_ROOT");
> +		if (err != -ENOMEM)
> +			err = -EIO;
>   		goto err_out;
>   	}
>   
>   	a = (*ctx)->attr;
>   	if (a->non_resident) {
>   		ntfs_error(ni->vol->sb, "Non-resident $INDEX_ROOT detected");
> +		err = -EIO;
>   		goto err_out;
>   	}
>   
> -	ir = (struct index_root *)((char *)a + le16_to_cpu(a->data.resident.value_offset));
> +	return (struct index_root *)((char *)a + le16_to_cpu(a->data.resident.value_offset));
>   err_out:
> -	if (!ir) {
> -		ntfs_attr_put_search_ctx(*ctx);
> -		*ctx = NULL;
> -	}
> -	return ir;
> +	ntfs_attr_put_search_ctx(*ctx);
> +	*ctx = NULL;
> +	return ERR_PTR(err);
>   }
>   
>   static struct index_root *ntfs_ir_lookup2(struct ntfs_inode *ni, __le16 *name, u32 len)
> @@ -699,8 +704,9 @@ static struct index_root *ntfs_ir_lookup2(struct ntfs_inode *ni, __le16 *name, u
>   	struct index_root *ir;
>   
>   	ir = ntfs_ir_lookup(ni, name, len, &ctx);
> -	if (ir)
> -		ntfs_attr_put_search_ctx(ctx);
> +	if (IS_ERR(ir))
> +		return NULL;
> +	ntfs_attr_put_search_ctx(ctx);
>   	return ir;
>   }
>   
> @@ -712,8 +718,8 @@ static int ntfs_ir_move_to_base(struct ntfs_index_context *icx)
>   	int ret = 0;
>   
>   	ir = ntfs_ir_lookup(icx->idx_ni, icx->name, icx->name_len, &ctx);
> -	if (!ir)
> -		return -ENOENT;
> +	if (IS_ERR(ir))
> +		return PTR_ERR(ir);
>   
>   	if (ctx->ntfs_ino->mft_no != icx->idx_ni->mft_no) {
>   		ret = ntfs_attr_record_move_to(ctx, icx->idx_ni);
> @@ -818,19 +824,21 @@ static int ntfs_ie_lookup(const void *key, const u32 key_len,
>   	return -EAGAIN;
>   }
>   
> -struct ntfs_inode *ntfs_ia_open(struct ntfs_index_context *icx, struct ntfs_inode *ni)
> +/* Set icx->ia_ni. Return 0, -ENOMEM, or -EIO. */
> +int ntfs_ia_open(struct ntfs_index_context *icx)
>   {
>   	struct inode *ia_vi;
>   
> -	ia_vi = ntfs_index_iget(VFS_I(ni), icx->name, icx->name_len);
> +	ia_vi = ntfs_index_iget(VFS_I(icx->idx_ni), icx->name, icx->name_len);
>   	if (IS_ERR(ia_vi)) {
>   		ntfs_error(icx->idx_ni->vol->sb,
>   				"Failed to open index allocation of inode %llu",
> -				(unsigned long long)ni->mft_no);
> -		return NULL;
> +				(unsigned long long)icx->idx_ni->mft_no);
> +		return PTR_ERR(ia_vi) == -ENOMEM ? -ENOMEM : -EIO;
>   	}
>   
> -	return NTFS_I(ia_vi);
> +	icx->ia_ni = NTFS_I(ia_vi);
> +	return 0;
>   }
>   
>   static int ntfs_ib_read(struct ntfs_index_context *icx, s64 vcn, struct index_block *dst)
> @@ -847,12 +855,12 @@ static int ntfs_ib_read(struct ntfs_index_context *icx, s64 vcn, struct index_bl
>   
>   	ret = ntfs_inode_attr_pread(VFS_I(icx->ia_ni), pos, icx->block_size, (u8 *)dst);
>   	if (ret != icx->block_size) {
> -		if (ret == -1)
> +		if (ret < 0)
>   			ntfs_error(icx->idx_ni->vol->sb, "Failed to read index block");
>   		else
>   			ntfs_error(icx->idx_ni->vol->sb,
>   				"Failed to read full index block at %lld\n", pos);
> -		return -EIO;
> +		return ret == -ENOMEM ? -ENOMEM : -EIO;
>   	}
>   
>   	post_read_mst_fixup((struct ntfs_record *)((u8 *)dst), icx->block_size);
> @@ -867,7 +875,7 @@ static int ntfs_icx_parent_inc(struct ntfs_index_context *icx)
>   {
>   	if (icx->pindex >= MAX_PARENT_VCN - 1) {
>   		ntfs_error(icx->idx_ni->vol->sb, "Index is over %d level deep", MAX_PARENT_VCN);
> -		return -EOPNOTSUPP;
> +		return -EIO;
>   	}
>   	icx->pindex++;
>   	return 0;
> @@ -934,8 +942,8 @@ int ntfs_index_lookup(const void *key, const u32 key_len, struct ntfs_index_cont
>   	}
>   
>   	ir = ntfs_ir_lookup(ni, icx->name, icx->name_len, &icx->actx);
> -	if (!ir)
> -		return -EIO;
> +	if (IS_ERR(ir))
> +		return PTR_ERR(ir);
>   
>   	a = icx->actx->attr;
>   	if (ntfs_index_root_inconsistent(ni->vol, a, ir, ni->mft_no)) {
> @@ -1017,11 +1025,9 @@ int ntfs_index_lookup(const void *key, const u32 key_len, struct ntfs_index_cont
>   	}
>   
>   	/* Child node present, descend into it. */
> -	icx->ia_ni = ntfs_ia_open(icx, ni);
> -	if (!icx->ia_ni) {
> -		err = -EIO;
> +	err = ntfs_ia_open(icx);
> +	if (err)
>   		goto err_out;
> -	}
>   
>   	ib = kvzalloc(icx->block_size, GFP_NOFS);
>   	if (!ib) {
> @@ -1039,10 +1045,9 @@ int ntfs_index_lookup(const void *key, const u32 key_len, struct ntfs_index_cont
>   
>   	ntfs_debug("Descend into node with s64 %lld.\n", vcn);
>   
> -	if (ntfs_ib_read(icx, vcn, ib)) {
> -		err = -EIO;
> +	err = ntfs_ib_read(icx, vcn, ib);
> +	if (err)
>   		goto err_out;
> -	}
>   	err = ntfs_ie_lookup(key, key_len, icx, &ib->index, &vcn, &ie);
>   	if (err != -EAGAIN) {
>   		if (err == -EINVAL || err == -ERANGE)
> @@ -1058,6 +1063,7 @@ int ntfs_index_lookup(const void *key, const u32 key_len, struct ntfs_index_cont
>   		ntfs_error(icx->idx_ni->vol->sb,
>   			"Index entry with child node found in a leaf node in inode 0x%llx.\n",
>   			(unsigned long long)ni->mft_no);
> +		err = -EIO;
>   		goto err_out;
>   	}
>   
> @@ -1417,11 +1423,7 @@ static int ntfs_ia_add(struct ntfs_index_context *icx)
>   		}
>   	}
>   
> -	icx->ia_ni = ntfs_ia_open(icx, icx->idx_ni);
> -	if (!icx->ia_ni)
> -		return -ENOENT;
> -
> -	return 0;
> +	return ntfs_ia_open(icx);
>   }
>   
>   static int ntfs_ir_reparent(struct ntfs_index_context *icx)
> @@ -1475,8 +1477,8 @@ static int ntfs_ir_reparent(struct ntfs_index_context *icx)
>   
>   retry:
>   	ir = ntfs_ir_lookup(icx->idx_ni, icx->name, icx->name_len, &ctx);
> -	if (!ir) {
> -		ret = -ENOENT;
> +	if (IS_ERR(ir)) {
> +		ret = PTR_ERR(ir);
>   		goto clear_bmp;
>   	}
>   
> @@ -2095,9 +2097,9 @@ static int ntfs_index_rm_node(struct ntfs_index_context *icx)
>   	ntfs_debug("Entering\n");
>   
>   	if (!icx->ia_ni) {
> -		icx->ia_ni = ntfs_ia_open(icx, icx->idx_ni);
> -		if (!icx->ia_ni)
> -			return -EINVAL;
> +		ret = ntfs_ia_open(icx);
> +		if (ret)
> +			return ret;
>   	}
>   
>   	ib = kvzalloc(icx->block_size, GFP_NOFS);
> @@ -2311,12 +2313,12 @@ struct index_entry *ntfs_index_walk_down(struct index_entry *ie, struct ntfs_ind
>   
>   		ictx->parent_pos[ictx->pindex] = 0;
>   		ictx->parent_vcn[ictx->pindex] = vcn;
> -		if (!ntfs_ib_read(ictx, vcn, ictx->ib)) {
> -			ictx->entry = ntfs_ie_get_first(&ictx->ib->index);
> -			entry = ictx->entry;
> -		} else
> -			entry = ERR_PTR(-EIO);
> -	} while (!IS_ERR(entry) && (entry->flags & INDEX_ENTRY_NODE));
> +		err = ntfs_ib_read(ictx, vcn, ictx->ib);
> +		if (err)
> +			return ERR_PTR(err);
> +		ictx->entry = ntfs_ie_get_first(&ictx->ib->index);
> +		entry = ictx->entry;
> +	} while (entry->flags & INDEX_ENTRY_NODE);
>   
>   	return entry;
>   }
> @@ -2333,6 +2335,7 @@ static struct index_entry *ntfs_index_walk_up(struct index_entry *ie,
>   {
>   	struct index_entry *entry = ie;
>   	s64 vcn;
> +	int err;
>   
>   	if (ictx->pindex <= 0)
>   		return NULL;
> @@ -2349,21 +2352,24 @@ static struct index_entry *ntfs_index_walk_up(struct index_entry *ie,
>   				ntfs_attr_put_search_ctx(ictx->actx);
>   			ictx->ir = ntfs_ir_lookup(ictx->idx_ni, ictx->name,
>   						  ictx->name_len, &ictx->actx);
> -			if (ictx->ir)
> +			if (!IS_ERR(ictx->ir)) {
>   				entry = ntfs_ie_get_by_pos(
>   					&ictx->ir->index,
>   					ictx->parent_pos[ictx->pindex]);
> -			else
> -				entry = ERR_PTR(-EIO);
> +			} else {
> +				entry = ERR_CAST(ictx->ir);
> +				ictx->ir = NULL;
> +			}
>   		} else {
>   			/* up into non-root node */
>   			vcn = ictx->parent_vcn[ictx->pindex];
> -			if (!ntfs_ib_read(ictx, vcn, ictx->ib)) {
> +			err = ntfs_ib_read(ictx, vcn, ictx->ib);
> +			if (!err)
>   				entry = ntfs_ie_get_by_pos(
>   					&ictx->ib->index,
>   					ictx->parent_pos[ictx->pindex]);
> -			} else
> -				entry = ERR_PTR(-EIO);
> +			else
> +				entry = ERR_PTR(err);
>   		}
>   		ictx->entry = entry;
>   	} while (!IS_ERR_OR_NULL(entry) && (ictx->pindex > 0) &&
> @@ -2422,9 +2428,10 @@ struct index_entry *ntfs_index_next(struct index_entry *ie, struct ntfs_index_co
>   		/* walk down if it has a subnode */
>   		if (flags & INDEX_ENTRY_NODE) {
>   			if (!ictx->ia_ni) {
> -				ictx->ia_ni = ntfs_ia_open(ictx, ictx->idx_ni);
> -				if (!ictx->ia_ni)
> -					return ERR_PTR(-EIO);
> +				int err = ntfs_ia_open(ictx);
> +
> +				if (err)
> +					return ERR_PTR(err);
>   			}
>   
>   			next = ntfs_index_walk_down(next, ictx);
> diff --git a/fs/ntfs/index.h b/fs/ntfs/index.h
> index bc2f1bbdfba..2911051d0a8 100644
> --- a/fs/ntfs/index.h
> +++ b/fs/ntfs/index.h
> @@ -109,7 +109,7 @@ int ntfs_index_lookup(const void *key, const u32 key_len,
>   void ntfs_index_entry_mark_dirty(struct ntfs_index_context *ictx);
>   int ntfs_index_add_filename(struct ntfs_inode *ni, struct file_name_attr *fn, u64 mref);
>   int ntfs_index_remove(struct ntfs_inode *ni, const void *key, const u32 keylen);
> -struct ntfs_inode *ntfs_ia_open(struct ntfs_index_context *icx, struct ntfs_inode *ni);
> +int ntfs_ia_open(struct ntfs_index_context *icx);
>   struct index_entry *ntfs_index_walk_down(struct index_entry *ie, struct ntfs_index_context *ictx);
>   struct index_entry *ntfs_index_next(struct index_entry *ie, struct ntfs_index_context *ictx);
>   int ntfs_index_rm(struct ntfs_index_context *icx);
> 

Looks good to me, thanks.

Tested with v8: with the same bad separator as in 6/9, getdents64()
returns -EIO after 317 names and does not end as if the directory were
complete.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>

