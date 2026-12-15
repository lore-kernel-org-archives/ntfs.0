Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331081;
	b=sNDyOt+KhCBR3eFoAkbqYVEfZWMvbvhVa0qCWGeNK75iocikY8I7YgcNC0OxrpVUL0OH
	 E5KUZGco6Jvx5lTjMn20JSQ7MkUXrjnf63OJTDAYeMlksvVkfIFbD8WJch1LcnJr2gvkE
	 gNFrvl1qZM4QCURQyza40IS3thZkUQETu4ZjxLvSbdK9A9bhhYoI41/3qqDgA+eJ5NM7a
	 gvsBrnYboV2KBLpx6M96xGwqrQmXhj7MJV9fz3FE560AUoRr+bH6BLigla9uuz0D2TWGc
	 7HL1NNltmC8PaM3UJGCKq6nTSh4T8hoL6XCLl429TfIhiLjd3c+irtgsxvVB5piuFpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331081;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=H3F/mMZwaqc+32arjsGLZBpFoLDHi4pWZGj0kWR0fK8=;
	b=ESzuHAbuhIQ0r8RuTZ6XTIIGHQoAJZtARkK4y88PFtj0PLJ3MKLT2wiP6FoF3u6bPzId
	 Bu+LuC+5ep+JkvXwo3tf2HFg6T6sF6hTD+auJPCYypTfHEMf6c8hOwLw9yw/ZIopm31Q6
	 B9g56Th7egLe+x8SwlnC5xVTZte/IWayFQfjN6sMshDhs4s/ahZ6J9KZfYw0XngE88fYa
	 CIIR3Obdki2NauBJbRsv26GxbrRqEjhdH1i4cRE6f02k5jqTEjy+nRVLGHAMgPoxFxHPL
	 kVizw8BjhDvRZngc2rfPZRaVGMwpPmzl+veersmWb/VEYRIzN2wsCe5D6T/9xdbz1TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MK8QcA+S;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A859606A31D
	for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 10:37:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A859606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MK8QcA+S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=H3F/mMZwaqc+32arjsGLZBpFoLDHi4pWZGj0kWR0fK8=;
	b=MK8QcA+SbdQa4a6LEBd7eJ9dYTqt0axPjGWc1xba2yYYceFP6oWjgZ02EtA6bU
	MaOriC4svk2wl8Z6juQfIDMAhuVbnJe86IEElQ8yTBFRngoxDA0vsnmxhVzrIIMx
	8WubosYaYF+a/cqIYZoYu+fLcIgN5NUdy5KtUlJ37MxGo=
Received: from [IPV6:2409:8900:1e87:de41:1d6b:232f:3a97:dae5] (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAX6nJuGCFrHLP0Lw--.17024S2;
	Tue, 15 Dec 2026 18:37:36 +0800 (CST)
Message-ID: <eab70802-c5e9-4856-a855-13f728363014@163.com>
Date: Tue, 15 Dec 2026 18:37:34 +0800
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
Subject: Re: [PATCH] ntfs: preserve the runlist on insert range allocation
 failure
To: Hyunchul Lee <hyc.lee@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Baolin Liu <liubaolin@kylinos.cn>, ntfs@lists.linux.dev
References: <20261215052156.581038-1-hyc.lee@gmail.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261215052156.581038-1-hyc.lee@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PygvCgAX6nJuGCFrHLP0Lw--.17024S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxur47ur43ZF4DAF1kZrWrXwb_yoWrXFW8p3
	4akwsIvr45X3sFgF13Xr4vkr45XrWrG3W8AF1UG3s7t3sYy3Z7KF1I9F4jqw4YqrZrZryr
	Z3W7KrW7KFnrWFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UjYLPUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6RBFEGshGHC34gAA3b



在 2026/12/15 13:21, Hyunchul Lee 写道:
> ntfs_rl_insert_range() splits a run or extends an adjacent run before
> allocating the replacement runlist. If allocation fails, the caller
> keeps the modified runlist, leaving a gap or overlap in the inode's
> VCN mappings.
> 
> Record the merge lengths while sizing the replacement. Apply the split
> and merge adjustments only to the copied runs, then let the existing
> VCN update loop set the start of the trailing runs. This keeps the
> original runlist intact on error without changing the allocation size.
> 
> Fixes: 11ccc9107dc4 ("ntfs: update runlist handling and cluster allocator")
> Closes: https://sashiko.dev/#/bug/linux-7a64c565-8f09-42fb-94dc-65e2b64ffc2b
> Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
> ---
>   fs/ntfs/runlist.c | 29 ++++++++++++++++-------------
>   1 file changed, 16 insertions(+), 13 deletions(-)
> 
> diff --git a/fs/ntfs/runlist.c b/fs/ntfs/runlist.c
> index 76ba6ab72b8a..4815246a27fc 100644
> --- a/fs/ntfs/runlist.c
> +++ b/fs/ntfs/runlist.c
> @@ -1794,6 +1794,7 @@ struct runlist_element *ntfs_rl_insert_range(struct runlist_element *dst_rl, int
>   {
>   	struct runlist_element *i_rl, *new_rl, *src_rl_origin = src_rl;
>   	struct runlist_element dst_rl_split;
> +	s64 merge_left = 0, merge_right = 0;
>   	s64 start_vcn;
>   	int new_1st_cnt, new_2nd_cnt, new_3rd_cnt, new_cnt;
>   
> @@ -1829,10 +1830,6 @@ struct runlist_element *ntfs_rl_insert_range(struct runlist_element *dst_rl, int
>   		dst_rl_split.vcn = i_rl[0].vcn;
>   		dst_rl_split.length = start_vcn - i_rl[0].vcn;
>   		dst_rl_split.lcn = i_rl[0].lcn;
> -
> -		i_rl[0].vcn = start_vcn;
> -		i_rl[0].length -= dst_rl_split.length;
> -		i_rl[0].lcn += dst_rl_split.length;
>   	} else {
>   		struct runlist_element *dst_rle, *src_rle;
>   merge_src_rle:
> @@ -1845,7 +1842,7 @@ struct runlist_element *ntfs_rl_insert_range(struct runlist_element *dst_rl, int
>   		src_rle = &src_rl[0];
>   		if (new_1st_cnt > 0 && ntfs_rle_lcn_contiguous(dst_rle, src_rle)) {
>   			WARN_ON(dst_rle->vcn + dst_rle->length != src_rle->vcn);
> -			dst_rle->length += src_rle->length;
> +			merge_left = src_rle->length;
>   			src_rl++;
>   			src_cnt--;
>   		} else {
> @@ -1854,7 +1851,7 @@ struct runlist_element *ntfs_rl_insert_range(struct runlist_element *dst_rl, int
>   			src_rle = &src_rl[src_cnt - 1];
>   
>   			if (ntfs_rle_lcn_contiguous(dst_rle, src_rle)) {
> -				dst_rle->length += src_rle->length;
> +				merge_right = src_rle->length;
>   				src_cnt--;
>   			}
>   		}
> @@ -1869,6 +1866,8 @@ struct runlist_element *ntfs_rl_insert_range(struct runlist_element *dst_rl, int
>   
>   	/* Copy the @dst_rl's first half to @new_rl */
>   	ntfs_rl_mc(new_rl, 0, dst_rl, 0, new_1st_cnt);
> +	if (merge_left)
> +		new_rl[new_1st_cnt - 1].length += merge_left;
>   	if (dst_rl_split.lcn >= LCN_HOLE) {
>   		ntfs_rl_mc(new_rl, new_1st_cnt, &dst_rl_split, 0, 1);
>   		new_1st_cnt++;
> @@ -1883,16 +1882,20 @@ struct runlist_element *ntfs_rl_insert_range(struct runlist_element *dst_rl, int
>   
>   		ntfs_rl_mc(new_rl, new_1st_cnt + new_2nd_cnt,
>   			   dst_rl, dst_1st_cnt, new_3rd_cnt);
> +		rl_3rd = &new_rl[new_1st_cnt + new_2nd_cnt];
> +		if (dst_rl_split.lcn >= LCN_HOLE) {
> +			rl_3rd->length -= dst_rl_split.length;
> +			rl_3rd->lcn += dst_rl_split.length;
> +		} else if (merge_right) {
> +			rl_3rd->length += merge_right;
> +		}
>   		/* Update vcn of the @dst_rl's second half runs to reflect
>   		 * appended @src_rl.
>   		 */
> -		if (new_1st_cnt + new_2nd_cnt == 0) {
> -			rl_3rd = &new_rl[new_1st_cnt + new_2nd_cnt + 1];
> -			rl = &new_rl[new_1st_cnt + new_2nd_cnt];
> -		} else {
> -			rl_3rd = &new_rl[new_1st_cnt + new_2nd_cnt];
> -			rl = &new_rl[new_1st_cnt + new_2nd_cnt - 1];
> -		}
> +		if (new_1st_cnt + new_2nd_cnt == 0)
> +			rl = rl_3rd++;
> +		else
> +			rl = rl_3rd - 1;
>   		do {
>   			rl_3rd->vcn = rl->vcn + rl->length;
>   			if (rl_3rd->length <= 0)

Looks good to me, thanks.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>

