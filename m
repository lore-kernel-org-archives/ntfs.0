Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331397;
	b=DG7ZSNQKP/qswUI0RUVhrMKRB0ufZ4ll94SFBSICpglGvQ8gQClCVMuZnj/4UrESEHtM
	 CvXIdqquFNbtq4tS2BG6uHHyfA+pCaAMX0bbAHc6xqgdIK3R8XpaaxRN5XB+U1UEFcQBQ
	 7dDDmz9EW3fdh2+e+iEtB/D9IlJdScVftvbu6i6mST30LT7YJUot0wDMSBL2nUgKHb1xI
	 AcCIYGgnYnnFIMPny0sBfLPNYjZDM2UMmLPSehU7gQqboYfgA5Qq92Xv/ngrwuDAv1Xg5
	 SORq59h3uBRhJd/9XKHNL5xYhgIORHvV6hpxvQ4GCUMzoef5iZ7mLtgTWCkOZLO+Pdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331397;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=J0YzJP+AaXkORILFwLbJJv3SPqmpGZ8+evC7beB1uts=;
	b=xz33XtBocw4QatpxqeWfFBh9IUKKhxmSROPVF8cSGdVm5HtM/431tvTlt2cJwcriJHN9
	 UdCSMbVo9i3EFDoZ+brIDsmzkMsKM9eUlrsR9NfVdCgYgyEuf73zsFrUsIFxGJ2XbyF4H
	 iYGazRKcCOYs0QmobOhUbZ3qPZ+kwnk7CBktNowL+prq7u5jpqCKOfqieYlzBXeuT6wSy
	 k9rKW3mYqqtITIKomfYYYblF1NzIVp+rNdBjJmp+oa3yY5tw08VhJAX7N7XEtLR1WzMAg
	 L4DKpdfol904aWeSbpUlggzU3wRBugF556zvSGaAmB4WKtce9tSuZkgC5cGHGa0/KOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=i+Jiiq39;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61570606A336
	for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 10:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61570606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=i+Jiiq39
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=J0YzJP+AaXkORILFwLbJJv3SPqmpGZ8+evC7beB1uts=;
	b=i+Jiiq39UgGLKXabzt98Ceub0HECUaFklySx0xbspila+3t0RsU84nwWtjS2M4
	a4aocOpb1rUZTP9YMZmCAotVxdkhjh71vMytDhHoBRvPjoJmY6sxWKTeRM/IfQ2M
	+gJECa2xevUp94YwcS/Z2KsRAQWIjDotZzKqnk+i4BTeY=
Received: from [IPV6:2409:8900:1e87:de41:1d6b:232f:3a97:dae5] (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wDnzxGyGSFrVmYJOA--.45055S2;
	Tue, 15 Dec 2026 18:42:58 +0800 (CST)
Message-ID: <17961be2-bc49-49c5-8dcd-ef74b577693c@163.com>
Date: Tue, 15 Dec 2026 18:42:57 +0800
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
Subject: Re: [PATCH] ntfs: insert a hole directly into the runlist
To: Hyunchul Lee <hyc.lee@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Baolin Liu <liubaolin@kylinos.cn>, ntfs@lists.linux.dev
References: <20261215061615.798860-1-hyc.lee@gmail.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261215061615.798860-1-hyc.lee@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDnzxGyGSFrVmYJOA--.45055S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3CFy7Ar17Wr1kGr4rGF45Jrb_yoWDAw1fp3
	sxKrZIvr4rXwnFg3WDtrs0kr4rWw4kGw1DAr1UGwn2ywnYvwn2qF12gF4vqw4rtrZrZryr
	XF129Fy7Ca9rXFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UUUUbUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6hKVYGshGbLsFgAA3W



在 2026/12/15 14:16, Hyunchul Lee 写道:
> FALLOC_FL_INSERT_RANGE always inserts a single hole. The attribute
> code allocates two temporary runlist elements and looks up the
> insertion point before ntfs_rl_insert_range() looks it up again.
> Splitting a run also adds the split offset to the right half's LCN
> even when the LCN is a delayed allocation marker.
> 
> Pass the VCN and length directly to ntfs_rl_insert_hole(). Locate the
> insertion point while validating the mapped runs and terminator under
> the runlist write lock. Extend an existing hole in place when possible.
> Otherwise allocate one replacement array, copy the prefix and suffix
> and adjust only physical LCNs when splitting a run. This keeps the
> original mappings intact if allocation fails.
> 
> Shift the trailing VCNs including the terminator and invalidate the
> lookup hint before returning to the attribute code.
> 
> Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
> ---
>   fs/ntfs/attrib.c  |  32 +--------
>   fs/ntfs/runlist.c | 177 ++++++++++++++++------------------------------
>   fs/ntfs/runlist.h |   3 +-
>   3 files changed, 65 insertions(+), 147 deletions(-)
> 
> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 33ce9b81ffcd..ced5665ccc0f 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -5885,51 +5885,23 @@ int ntfs_non_resident_attr_insert_range(struct ntfs_inode *ni, s64 start_vcn, s6
>   {
>   	struct ntfs_inode *base_ni = ntfs_base_inode(ni);
>   	struct ntfs_volume *vol = ni->vol;
> -	struct runlist_element *hole_rl, *rl;
>   	struct ntfs_attr_search_ctx *ctx;
>   	int ret;
> -	size_t new_rl_count;
>   
>   	if (ni->type != AT_DATA)
>   		return -EOPNOTSUPP;
>   	if (start_vcn > ntfs_bytes_to_cluster(vol, ni->allocated_size))
>   		return -EINVAL;
>   
> -	hole_rl = kmalloc(sizeof(*hole_rl) * 2, GFP_NOFS);
> -	if (!hole_rl)
> -		return -ENOMEM;
> -	hole_rl[0].vcn = start_vcn;
> -	hole_rl[0].lcn = LCN_HOLE;
> -	hole_rl[0].length = len;
> -	hole_rl[1].vcn = start_vcn + len;
> -	hole_rl[1].lcn = LCN_ENOENT;
> -	hole_rl[1].length = 0;
> -
>   	down_write(&ni->runlist.lock);
>   	ret = ntfs_attr_map_whole_runlist(ni);
> +	if (!ret)
> +		ret = ntfs_rl_insert_hole(&ni->runlist, start_vcn, len);
>   	if (ret) {
>   		up_write(&ni->runlist.lock);
> -		kfree(hole_rl);
>   		return ret;
>   	}
>   
> -	rl = ntfs_rl_find_vcn_nolock(ni->runlist.rl, start_vcn);
> -	if (!rl) {
> -		up_write(&ni->runlist.lock);
> -		kfree(hole_rl);
> -		return -EIO;
> -	}
> -
> -	rl = ntfs_rl_insert_range(ni->runlist.rl, (int)ni->runlist.count,
> -				  hole_rl, 1, &new_rl_count);
> -	if (IS_ERR(rl)) {
> -		up_write(&ni->runlist.lock);
> -		kfree(hole_rl);
> -		return PTR_ERR(rl);
> -	}
> -	ni->runlist.rl =  rl;
> -	ni->runlist.count = new_rl_count;
> -
>   	ni->allocated_size += ntfs_cluster_to_bytes(vol, len);
>   	ni->data_size += ntfs_cluster_to_bytes(vol, len);
>   	if (ntfs_cluster_to_bytes(vol, start_vcn) < ni->initialized_size)
> diff --git a/fs/ntfs/runlist.c b/fs/ntfs/runlist.c
> index 4815246a27fc..2399f4b08532 100644
> --- a/fs/ntfs/runlist.c
> +++ b/fs/ntfs/runlist.c
> @@ -1788,127 +1788,74 @@ static inline bool ntfs_rle_contain(struct runlist_element *rle, s64 vcn)
>   		return false;
>   }
>   
> -struct runlist_element *ntfs_rl_insert_range(struct runlist_element *dst_rl, int dst_cnt,
> -				      struct runlist_element *src_rl, int src_cnt,
> -				      size_t *new_rl_cnt)
> +/*
> + * Insert a hole into a fully mapped runlist under its write lock.
> + * On error the caller retains the original runlist and count.
> + */
> +int ntfs_rl_insert_hole(struct runlist *runlist, s64 vcn, s64 len)
>   {
> -	struct runlist_element *i_rl, *new_rl, *src_rl_origin = src_rl;
> -	struct runlist_element dst_rl_split;
> -	s64 merge_left = 0, merge_right = 0;
> -	s64 start_vcn;
> -	int new_1st_cnt, new_2nd_cnt, new_3rd_cnt, new_cnt;
> -
> -	if (!dst_rl || !src_rl || !new_rl_cnt)
> -		return ERR_PTR(-EINVAL);
> -	if (dst_cnt <= 0 || src_cnt <= 0)
> -		return ERR_PTR(-EINVAL);
> -	if (!(dst_rl[dst_cnt - 1].lcn == LCN_ENOENT &&
> -	      dst_rl[dst_cnt - 1].length == 0) ||
> -	    src_rl[src_cnt - 1].lcn < LCN_HOLE)
> -		return ERR_PTR(-EINVAL);
> -
> -	start_vcn = src_rl[0].vcn;
> -
> -	i_rl = ntfs_rl_find_vcn_nolock(dst_rl, start_vcn);
> -	if (!i_rl ||
> -	    (i_rl->lcn == LCN_ENOENT && i_rl->vcn != start_vcn) ||
> -	    (i_rl->lcn != LCN_ENOENT && !ntfs_rle_contain(i_rl, start_vcn)))
> -		return ERR_PTR(-EINVAL);
> -
> -	new_1st_cnt = (int)(i_rl - dst_rl);
> -	if (new_1st_cnt > dst_cnt)
> -		return ERR_PTR(-EINVAL);
> -	new_3rd_cnt = dst_cnt - new_1st_cnt;
> -	if (new_3rd_cnt < 1)
> -		return ERR_PTR(-EINVAL);
> -
> -	if (i_rl[0].vcn != start_vcn) {
> -		if (i_rl[0].lcn == LCN_HOLE && src_rl[0].lcn == LCN_HOLE)
> -			goto merge_src_rle;
> -
> -		/* split @i_rl[0] and create @dst_rl_split */
> -		dst_rl_split.vcn = i_rl[0].vcn;
> -		dst_rl_split.length = start_vcn - i_rl[0].vcn;
> -		dst_rl_split.lcn = i_rl[0].lcn;
> -	} else {
> -		struct runlist_element *dst_rle, *src_rle;
> -merge_src_rle:
> -
> -		/* not split @i_rl[0] */
> -		dst_rl_split.lcn = LCN_ENOENT;
> -
> -		/* merge @src_rl's first run and @i_rl[0]'s left run if possible */
> -		dst_rle = &dst_rl[new_1st_cnt - 1];
> -		src_rle = &src_rl[0];
> -		if (new_1st_cnt > 0 && ntfs_rle_lcn_contiguous(dst_rle, src_rle)) {
> -			WARN_ON(dst_rle->vcn + dst_rle->length != src_rle->vcn);
> -			merge_left = src_rle->length;
> -			src_rl++;
> -			src_cnt--;
> -		} else {
> -			/* merge @src_rl's last run and @i_rl[0]'s right if possible */
> -			dst_rle = &dst_rl[new_1st_cnt];
> -			src_rle = &src_rl[src_cnt - 1];
> -
> -			if (ntfs_rle_lcn_contiguous(dst_rle, src_rle)) {
> -				merge_right = src_rle->length;
> -				src_cnt--;
> -			}
> -		}
> +	struct runlist_element *rl = runlist->rl;
> +	size_t count = runlist->count, pos = 0, i;
> +	s64 end = 0;
> +
> +	if (!rl || !count)
> +		return -EIO;
> +
> +	/* Locate the insertion point and validate before extending a hole. */
> +	for (i = 0; i < count - 1; i++) {
> +		if (rl[i].vcn != end || rl[i].length <= 0 ||
> +		    rl[i].lcn < LCN_HOLE ||
> +		    check_add_overflow(end, rl[i].length, &end))
> +			return -EIO;
> +		if (end <= vcn)
> +			pos = i + 1;
>   	}
> +	if (rl[i].vcn != end || rl[i].length || rl[i].lcn != LCN_ENOENT)
> +		return -EIO;
> +	if (vcn < 0 || vcn > end || len <= 0 || end > S64_MAX - len)
> +		return -EINVAL;
>   
> -	new_2nd_cnt = src_cnt;
> -	new_cnt = new_1st_cnt + new_2nd_cnt + new_3rd_cnt;
> -	new_cnt += dst_rl_split.lcn >= LCN_HOLE ? 1 : 0;
> -	new_rl = kvzalloc_objs(*new_rl, new_cnt, GFP_NOFS);
> -	if (!new_rl)
> -		return ERR_PTR(-ENOMEM);
> -
> -	/* Copy the @dst_rl's first half to @new_rl */
> -	ntfs_rl_mc(new_rl, 0, dst_rl, 0, new_1st_cnt);
> -	if (merge_left)
> -		new_rl[new_1st_cnt - 1].length += merge_left;
> -	if (dst_rl_split.lcn >= LCN_HOLE) {
> -		ntfs_rl_mc(new_rl, new_1st_cnt, &dst_rl_split, 0, 1);
> -		new_1st_cnt++;
> -	}
> -	/* Copy the @src_rl to @new_rl */
> -	ntfs_rl_mc(new_rl, new_1st_cnt, src_rl, 0, new_2nd_cnt);
> -	/* Copy the @dst_rl's second half to @new_rl */
> -	if (new_3rd_cnt >= 1) {
> -		struct runlist_element *rl, *rl_3rd;
> -		int dst_1st_cnt = dst_rl_split.lcn >= LCN_HOLE ?
> -			new_1st_cnt - 1 : new_1st_cnt;
> -
> -		ntfs_rl_mc(new_rl, new_1st_cnt + new_2nd_cnt,
> -			   dst_rl, dst_1st_cnt, new_3rd_cnt);
> -		rl_3rd = &new_rl[new_1st_cnt + new_2nd_cnt];
> -		if (dst_rl_split.lcn >= LCN_HOLE) {
> -			rl_3rd->length -= dst_rl_split.length;
> -			rl_3rd->lcn += dst_rl_split.length;
> -		} else if (merge_right) {
> -			rl_3rd->length += merge_right;
> +	if (pos && rl[pos].vcn == vcn && rl[pos - 1].lcn == LCN_HOLE)
> +		pos--;
> +	if (rl[pos].lcn == LCN_HOLE) {
> +		rl[pos].length += len;
> +	} else {
> +		struct runlist_element *new_rl, *tail;
> +		s64 offset = vcn - rl[pos].vcn;
> +		size_t extra = offset ? 2 : 1;
> +
> +		if (rl[pos].lcn > S64_MAX - offset)
> +			return -EIO;
> +		new_rl = kvmalloc_objs(*new_rl, size_add(count, extra), GFP_NOFS);
> +		if (!new_rl)
> +			return -ENOMEM;
> +
> +		tail = new_rl + pos + extra;
> +		memcpy(new_rl, rl, pos * sizeof(*rl));
> +		memcpy(tail, rl + pos, (count - pos) * sizeof(*rl));
> +		if (offset) {
> +			new_rl[pos] = rl[pos];
> +			new_rl[pos].length = offset;
> +			pos++;
> +			tail->vcn = vcn;
> +			tail->length -= offset;
> +			if (tail->lcn >= 0)
> +				tail->lcn += offset;
>   		}
> -		/* Update vcn of the @dst_rl's second half runs to reflect
> -		 * appended @src_rl.
> -		 */
> -		if (new_1st_cnt + new_2nd_cnt == 0)
> -			rl = rl_3rd++;
> -		else
> -			rl = rl_3rd - 1;
> -		do {
> -			rl_3rd->vcn = rl->vcn + rl->length;
> -			if (rl_3rd->length <= 0)
> -				break;
> -			rl = rl_3rd;
> -			rl_3rd++;
> -		} while (1);
> +		new_rl[pos].vcn = vcn;
> +		new_rl[pos].lcn = LCN_HOLE;
> +		new_rl[pos].length = len;
> +		kvfree(rl);
> +		rl = new_rl;
> +		runlist->rl = rl;
> +		runlist->count += extra;
>   	}
> -	*new_rl_cnt = new_1st_cnt + new_2nd_cnt + new_3rd_cnt;
>   
> -	kvfree(dst_rl);
> -	kvfree(src_rl_origin);
> -	return new_rl;
> +	/* Shift the following runs, including the terminator. */
> +	for (i = pos + 1; i < runlist->count; i++)
> +		rl[i].vcn += len;
> +	runlist->rl_hint = -1;
> +	return 0;
>   }
>   
>   struct runlist_element *ntfs_rl_punch_hole(struct runlist_element *dst_rl, int dst_cnt,
> diff --git a/fs/ntfs/runlist.h b/fs/ntfs/runlist.h
> index 0d4c32b1a338..a61b73d736b3 100644
> --- a/fs/ntfs/runlist.h
> +++ b/fs/ntfs/runlist.h
> @@ -87,8 +87,7 @@ int ntfs_rl_truncate_nolock(const struct ntfs_volume *vol,
>   		struct runlist *const runlist, const s64 new_length);
>   int ntfs_rl_sparse(struct runlist_element *rl);
>   s64 ntfs_rl_get_compressed_size(struct ntfs_volume *vol, struct runlist_element *rl);
> -struct runlist_element *ntfs_rl_insert_range(struct runlist_element *dst_rl, int dst_cnt,
> -		struct runlist_element *src_rl, int src_cnt, size_t *new_cnt);
> +int ntfs_rl_insert_hole(struct runlist *runlist, s64 vcn, s64 len);
>   struct runlist_element *ntfs_rl_punch_hole(struct runlist_element *dst_rl, int dst_cnt,
>   		s64 start_vcn, s64 len, struct runlist_element **punch_rl,
>   		size_t *new_rl_cnt);

    Looks good to me, thanks.
    This one sits on "preserve the runlist on insert range
allocation failure" and does not apply on its own, so I
tested the two together:
the insert range paths on a file with alternating data
and holes.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>

