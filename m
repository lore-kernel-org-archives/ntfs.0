Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949326;
	b=yOoll1sPWL23OiE85oaP0PwJbOoEJFU4I9Af+1BJ4LRN4b3jNneygs47YMLhSh22/9ga
	 HPLiLtWcIc1aWs6dENbdj76guw2PdLn9w6okxRgPrS67+mssZQ5CO3g2KKhszdK+SOvcq
	 ljnC5GMfp6HHM5GbgmanQvtZDBONoU58wfK0MG1Fx+0A2tnjA9fnXLRxZwlKbtQB8qwTs
	 zXvDSui0R0ihqMfi7AZuV8hreGRm4OF2qm8U8BVXRXVIwc4a2NCBM94Gc7Gpc0stIZ4Jw
	 rCSCy6zmpIXxV8U+bVzMCO99y4PyaClQRpYNfLnuXmrladwOTWqSNXiYQwebgip18fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949326;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=6u5liLYluM9YHk4XT9OCfXnahodFd0MmxGncq6dvQ0Q=;
	b=iF75BXWPSJFJGyX2JHnskNDcjVBXBJNUVO2ILIrAKogydoHkq7yA8NLyBdY7zNdit0az
	 lNhL0mD9a+FZ/yxYaeh2Rgh7d9NDWr/OE1g+VvIwB0jzrcBjFo0n60Cb4L9/5na/SjInp
	 pekqAfLrTcn1rQZfmNePGSwr/0jo96EwrUwd0zNz16V5OgGG86SieJXNxu0qR1CZgkOoc
	 Sr4jY69JegCewiq9xG3JeFdq8UsQtmxtScu7VIUyGAd6zedjz11Hy1i1qs4fFSwgUns0g
	 snQOzwI/89xOQqTRQlbpybqKU1c+dCdsfOt1MKuOg03BIgiuQ/KEnYgOOu7uXQZ6jSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nrrJkEox;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA061606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 14:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA061606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nrrJkEox
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=6u5liLYluM9YHk4XT9OCfXnahodFd0MmxGncq6dvQ0Q=;
	b=nrrJkEoxYulNlAZ8GegZCLf9GJRwEWJK8uqitzNyEuCD/mneLcXQmT9IUDkOOB
	hQ4ittLxSc8PpxEIkEET6L5ZEMANJtd4Q+qev7xYLzGfATIXxXwkkasCDyWZbqeN
	vBcsjphMNt06XVRnSUtnu6Fu7suL4xy7KpVIZGEnDBBgg=
Received: from [IPV6:2409:8951:626:808:12c7:f917:a010:ca65] (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgA3_pl7hyprxHhqNQ--.59676S2;
	Tue, 22 Dec 2026 22:21:47 +0800 (CST)
Message-ID: <3fbd75ab-9444-4fbc-9f48-54bdfe9bb2f3@163.com>
Date: Tue, 22 Dec 2026 22:21:47 +0800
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
Subject: Re: [PATCH] ntfs: make the attribute resident under the runlist lock
 in collapse range
To: Kyungjae Lee <holyting07@gmail.com>, linkinjeon@kernel.org,
 hyc.lee@gmail.com
Cc: liubaolin@kylinos.cn, ntfs@lists.linux.dev
References: <20261222112508.3098685-1-holyting07@gmail.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261222112508.3098685-1-holyting07@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PygvCgA3_pl7hyprxHhqNQ--.59676S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Jr1fuFWruF1fuF45Ww17Jrb_yoW7GF1Dpa
	9IyrZ3t3s8Zrn29wnrtw4UXa4Ivw4rtryjgrWrJwn2yas0vw1xtFyagr95XF12qrW8KF4D
	XF4UW39rAFZ8ZFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U2zuZUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6RtlMGsqh3uGZgAA36



在 2026/12/22 19:25, Kyungjae Lee 写道:
> When a collapse range removes all clusters of a non-resident attribute,
> ntfs_non_resident_attr_collapse_range() drops ni->runlist.lock and then
> calls ntfs_attr_make_resident(). ntfs_attr_make_resident() walks the
> runlist in ntfs_cluster_free(), which expects it to be locked for
> writing, and then frees ni->runlist.rl and clears it.
> 
> FIEMAP does not take the inode lock. ntfs_read_iomap_begin_non_resident()
> takes only the runlist lock, and maps and merges runlist fragments under
> it. FIEMAP on the same file while collapse range makes the attribute
> resident therefore uses the runlist array after it was freed, frees it a
> second time when it merges a fragment, or dereferences ni->runlist.rl
> after it was cleared. It can also map the collapsed clusters back in
> while the attribute record still holds the old mapping pairs.
> 
> Keep the runlist lock held from the runlist update until
> ntfs_attr_make_resident() has returned.
> 
> The problem was found with an AI assistant, and the fix and this
> changelog were written with the same assistant. Tested under QEMU on
> x86_64: with the change, FIEMAP running against repeated whole-file
> collapse ranges gives no KASAN or lockdep report.
> 
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
> ---
> Based on ntfs-next 2b1076d09098 (tags/ntfs-for-7.5-rc1); attrib.c is
> the same at d2faffaa16da. It does not apply as is to v7.4 or linus/master, where a failed
> ntfs_attr_get_search_ctx() is checked with "if (!ctx)", nor to v7.1
> through v7.3, where the code around both hunks differs. The unlocked
> call is there in all of them; I can send backports. v7.1.y also lacks
> 91709ba5d6d7 ("ntfs: protect runlist updates with the runlist lock"),
> so its ntfs_non_resident_attr_shrink() calls ntfs_attr_make_resident()
> without the runlist lock as well.
> 
> ntfs_non_resident_attr_shrink() already calls ntfs_attr_get_search_ctx()
> and writes the mapping pairs with the runlist lock held, so the lock
> order is the same as there.
> 
> "ntfs: remove the extents when collapse range frees all clusters", which
> I sent separately, changes the lines just above the first hunk. Either
> patch applies to 2b1076d09098; the second one needs "git am -3".
> 
> Tested on x86_64 under QEMU, FIEMAP against whole-file collapse ranges:
> - With KASAN and lockdep: before the change, KASAN reports
>    use-after-free and double free of the runlist array; with it, a
>    90-second run (87458 collapses, 8778677 FIEMAP calls) gave
>    no KASAN or lockdep report.
> - Without debug options: with the change, a 90-second run (335696
>    collapses, 353859274 FIEMAP calls) gave no report.
> - With the change, the free cluster count after a 90-second run matched
>    the count read from $Bitmap after a remount, and an offline check of
>    the image found no cross-linked clusters.
> 
> checkpatch.pl --strict reports only the Assisted-by line. A W=1 build of
> fs/ntfs/attrib.o gives no warnings.
> 
> A reproducer will be sent privately to the maintainers.
> 
>   fs/ntfs/attrib.c | 7 +++++--
>   1 file changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 6ab27cc1dc78..7bcae39a0715 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -5998,10 +5998,10 @@ int ntfs_non_resident_attr_collapse_range(struct ntfs_inode *ni, s64 start_vcn,
>   			goto out_rl;
>   		}
>   	}
> -	up_write(&ni->runlist.lock);
>   
>   	ctx = ntfs_attr_get_search_ctx(base_ni, NULL);
>   	if (IS_ERR(ctx)) {
> +		up_write(&ni->runlist.lock);
>   		ret = PTR_ERR(ctx);
>   		ctx = NULL;
>   		goto out_rl;
> @@ -6009,13 +6009,16 @@ int ntfs_non_resident_attr_collapse_range(struct ntfs_inode *ni, s64 start_vcn,
>   
>   	ret = ntfs_attr_lookup(ni->type, ni->name, ni->name_len,
>   			       CASE_SENSITIVE, 0, NULL, 0, ctx);
> -	if (ret)
> +	if (ret) {
> +		up_write(&ni->runlist.lock);
>   		goto out_ctx;
> +	}
>   
>   	ctx->attr->data.non_resident.data_size = cpu_to_le64(ni->data_size);
>   	ctx->attr->data.non_resident.initialized_size = cpu_to_le64(ni->initialized_size);
>   	if (ni->allocated_size == 0)
>   		ntfs_attr_make_resident(ni, ctx);
> +	up_write(&ni->runlist.lock);
>   	mark_mft_record_dirty(ctx->ntfs_ino);
>   
>   	ret = ntfs_cluster_free_from_rl(vol, punch_rl);
> base-commit: 2b1076d090983d56320f6054f2b6c2141997429a

Hi Kyungjae,
    Thanks for the patch.
    Looks good to me, thanks.
    Tested with FIEMAP running against repeated whole-file collapse
ranges on a file with 4096 one-cluster runs, under KASAN and lockdep:
without the patch the kernel oopses in ntfs_attr_vcn_to_rl() within a
minute, with it 60 seconds gave no report, and collapse and truncate on
other files behave as before.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>

