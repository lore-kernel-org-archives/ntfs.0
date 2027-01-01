Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798779681;
	b=IFcy4kRDq4krN7DB4hhv7TglNfe4SJfwnG1kaKM68SRMUFVTuRI1t13gT72HSsXR2XY+
	 9zmd2A9GMyVvuLp6UumRoUOr/nV3AzsIZ3jFMLQY+g28W7DKW2xFgpo7+q/AN6FLws8Nb
	 3gsNlHmFO171c7xNjuppJEsL9eND9NzyLveBO+fPdFKIiO5AgOt1eA6mxeBN/IkYESQAU
	 flJmaYc8+O1XcAZEnXCRFdk4eodVmaIcIlVYykWmgeY8HNQaciP8qZGfAuPBdHe/E5kx/
	 VpYHxgbhq+HLNpirzViFskLzqan7mTji5yvMve/bJvXcrdNBCbQI0a/7SHemB207t+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798779681;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=jRSMr/TMdtQL+uGW954Ig3p6QtqXzi0Xw64gIG5VbwQ=;
	b=CU5EWRAwZDk9URYfagVw2VajNJbYvCdEaN1G1OSOETUaqCo/Xi54VWIkWStcSeQrvEGO
	 k5/hpEHhqlOrrjw7neG7/hizHDwxwYFXYk95cqL/JU1/Ly3OhESaCwZntUHnVNXN7XDpB
	 mLO9SItOCEWsrQZeBXqEg62ta0HoEha2CA3ewUvsyXm3Vu3QG3GL2PjNlz0+tpGT8A2gi
	 yGVmbaeoK4ESj6uijyh0hnwxnskzyaT3eKP6r+cz7YQYbjk/Nxkn2gXQfPKaTAoyZJedW
	 pngITSA5AstEtKLITVV33BsMFVG8WrHDlZQHa7kSJc0DGyJFjAJ64A7BbrHOHcLnmHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Fug9K4sl;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98F5C606A68C
	for <ntfs@lists.linux.dev>; Fri,  1 Jan 2027 05:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98F5C606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Fug9K4sl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=jRSMr/TMdtQL+uGW954Ig3p6QtqXzi0Xw64gIG5VbwQ=;
	b=Fug9K4slKB5IJ2FShio8g+3c/5bynDfvGA3fuGa5dxhwF5J3Nduu4kYfxivASy
	gruVE0yS/af27sG/boAskK7R+rAV+5y5gN8T/tvg8CIk2ob0ECeSPSeyuPcvwUIS
	vfrIAkC+kvFsw+jOs+tTssm5dcEnQSGLkpM+JIBV5juqs=
Received: from [IPV6:2409:8900:1fd7:d05e:a482:c103:eba6:e327] (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3H6UUMzdr1EkkTA--.21874S2;
	Fri, 01 Jan 2027 13:01:09 +0800 (CST)
Message-ID: <7a303fbe-54e8-4dd6-85e2-cbf47f37ded8@163.com>
Date: Fri, 1 Jan 2027 13:01:08 +0800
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
Subject: Re: [PATCH v8 6/9] ntfs: return an error from readdir when the index
 cannot be read
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev
References: <20261231-ntfs-metadata-folio-nofs-v8-0-03cc4734122a@proton.me>
 <20261231-ntfs-metadata-folio-nofs-v8-6-03cc4734122a@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261231-ntfs-metadata-folio-nofs-v8-6-03cc4734122a@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3H6UUMzdr1EkkTA--.21874S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGFW3Ar47CFWUAw47GryUKFg_yoWrurykpr
	W7GF95Ka95Jr17AFs2kF4Uuw13uw1FgrWUGrWUGw1fK3saqw1DKFyftr1FgFy8tFWrC39r
	XF4jqFWUW3WUZrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UUGYJUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6hV6RWs3MxUmAgAA3e



在 2027/1/1 03:21, Ernest Borowski via B4 Relay 写道:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> ntfs_readdir() returns 0 when it cannot read an index block, runs out
> of memory while it walks the index or finds a damaged index.
> The directory then looks shorter than it is, or empty, and "rm -r"
> or a backup goes on without the missing names. ntfs_index_walk_up() also
> returns NULL, as at the end of the index, when it cannot read a parent
> block.
> 
> Return the error. getdents64() drops it when it already has names
> to return, but the next call starts after them and meets it again. ksmbd
> and nfsd drop the names of the call that fails. An error about an entry
> behind the one where the caller stops is not returned, since the caller
> has not got there.
> 
> tests/ntfs_readdir_error.sh in linux-ntfs [1] fails without this change.
> 
> Link: https://github.com/xerrni/linux-ntfs [1]
> Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> ---
>   fs/ntfs/dir.c   | 27 +++++++++++++++++----------
>   fs/ntfs/index.c |  8 ++++----
>   2 files changed, 21 insertions(+), 14 deletions(-)
> 
> diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
> index f4160989fda..10e9d7aa846 100644
> --- a/fs/ntfs/dir.c
> +++ b/fs/ntfs/dir.c
> @@ -831,7 +831,8 @@ static int ntfs_readdir_fill(struct file *file, const struct dir_context *actor,
>   			if (!err || (next->flags & INDEX_ENTRY_END)) {
>   				next = ntfs_index_next(next, ictx);
>   				if (IS_ERR_OR_NULL(next)) {
> -					err = next ? PTR_ERR(next) : -ENOENT;
> +					err = PTR_ERR_OR_ZERO(next);
> +					private->end_in_iterate = !next;
>   					goto out;
>   				}
>   			}
> @@ -863,12 +864,15 @@ static int ntfs_readdir_fill(struct file *file, const struct dir_context *actor,
>   	}
>   
>   	/* Find the index root attribute in the mft record. */
> -	if (ntfs_attr_lookup(AT_INDEX_ROOT, I30, 4, CASE_SENSITIVE, 0, NULL, 0,
> -				ctx)) {
> -		ntfs_error(sb, "Index root attribute missing in directory inode %llu",
> -				ndir->mft_no);
> +	err = ntfs_attr_lookup(AT_INDEX_ROOT, I30, 4, CASE_SENSITIVE, 0, NULL,
> +			0, ctx);
> +	if (err) {
> +		if (err == -ENOENT) {
> +			ntfs_error(sb, "Index root attribute missing in directory inode %llu",
> +				   ndir->mft_no);
> +			err = -EIO;
> +		}
>   		ntfs_attr_put_search_ctx(ctx);
> -		err = -ENOMEM;
>   		goto out;
>   	}
>   
> @@ -1041,10 +1045,6 @@ static int ntfs_readdir_fill(struct file *file, const struct dir_context *actor,
>   		kfree(cnir);
>   	}
>   
> -	if (err) {
> -		private->end_in_iterate = true;
> -		err = 0;
> -	}
>   	ntfs_index_ctx_put(ictx);
>   	kfree(nir);
>   	kfree(ra);
> @@ -1153,6 +1153,13 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
>   			       fn->file_name_length * sizeof(__le16));
>   		}
>   		private->curr_pos = actor->pos;
> +		/* The error is about an entry that was not reached yet. */
> +		if (stop)
> +			err = 0;
> +		/*
> +		 * getdents() drops an error if it returned names. The next call
> +		 * then starts after them and meets it again.
> +		 */
>   		if (err || stop || private->end_in_iterate)
>   			break;
>   
> diff --git a/fs/ntfs/index.c b/fs/ntfs/index.c
> index a294fb3491b..394e5c31609 100644
> --- a/fs/ntfs/index.c
> +++ b/fs/ntfs/index.c
> @@ -2354,7 +2354,7 @@ static struct index_entry *ntfs_index_walk_up(struct index_entry *ie,
>   					&ictx->ir->index,
>   					ictx->parent_pos[ictx->pindex]);
>   			else
> -				entry = NULL;
> +				entry = ERR_PTR(-EIO);
>   		} else {
>   			/* up into non-root node */
>   			vcn = ictx->parent_vcn[ictx->pindex];
> @@ -2363,10 +2363,10 @@ static struct index_entry *ntfs_index_walk_up(struct index_entry *ie,
>   					&ictx->ib->index,
>   					ictx->parent_pos[ictx->pindex]);
>   			} else
> -				entry = NULL;
> +				entry = ERR_PTR(-EIO);
>   		}
>   		ictx->entry = entry;
> -	} while (entry && (ictx->pindex > 0) &&
> +	} while (!IS_ERR_OR_NULL(entry) && (ictx->pindex > 0) &&
>   		 (entry->flags & INDEX_ENTRY_END));
>   	return entry;
>   }
> @@ -2439,7 +2439,7 @@ struct index_entry *ntfs_index_next(struct index_entry *ie, struct ntfs_index_co
>   	}
>   
>   	/* return NULL if stuck at end of a block */
> -	if (next && (next->flags & INDEX_ENTRY_END))
> +	if (!IS_ERR_OR_NULL(next) && (next->flags & INDEX_ENTRY_END))
>   		next = NULL;
>   
>   	return next;
> 

Looks good to me, thanks.

Tested with v8: a node block whose separator points outside the index
allocation makes getdents64() return -EIO after 317 names, where the
base kernel ends as if the directory were complete.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>

