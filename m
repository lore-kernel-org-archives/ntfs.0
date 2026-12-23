Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045844;
	b=BC6UKY6O7cvEi41mX+kEJshasiunzBywXf2+oNrnvfPEkdEJRQ0i7hOi9aNNGNMjdgnJ
	 0TUiA4DjxExSJOY20FQUEHamtyyX9BwuBhiia7Et03/Z/0xQ87T0EMvNHOD5+0l/XTYd7
	 Wan5aUxdhjH1OlW/Gf3884OGpffNbFLIZDsxK+NhsvqIAiB92FCj3wRO6MTFr2QSywqSf
	 SFIATym7RXnutanCzXr+zaMokzJ/rkFF12QYOmRewhaLRIV1raSgkifwzEbJ36Qymbb7H
	 gU33y8HEW382Ma68kMABpSfsPUARhe0+ZMYOlKLEcu/08/tPxx9rMYX+Q3cKcH3dl8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045844;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yyV2Y2iTYnCr1xp2XV4PiiPpUeMjn5yPi5B9CRTfq0I=;
	b=4+H9UUYtEVlgMlmW9xEmrFGbt1j1PJS8+d6ziOQ67VXxZHoZaDol0+0sKv9144KzVavU
	 8SO4XaVKsTNfPuXoBrIcLb8TEYh+S3/dhIZgQHnTNLk/L5MqGwwtAhl6xkTvYbbA7QUdu
	 hk72jLbmgq0vZ6nBO6YbIRQv2E0Ue1B0RcSx1o8f//RrtK2RDsC6LeG7qClFu52NLPESm
	 2BHhDwCxEC1DpNBsUQ3NyLyUenkpU3JH4VpaDJOXVpbU7haKO8wY4wi9bWw7jAQxnJGaN
	 m90zC2I4+1inkJ3qbxsylf8DGNmBoSGC8AdQYZcWOsdjVWv/i5gi3cbCCQ1FFsuZXsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdBJiqlB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60BA1606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 17:10:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdBJiqlB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5D381F000DA;
	Wed, 23 Dec 2026 17:10:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798045844;
	bh=yyV2Y2iTYnCr1xp2XV4PiiPpUeMjn5yPi5B9CRTfq0I=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=DdBJiqlBfgxyJFCByZD7/bnxdW6c8Pl0opaG5yWtK+bp5p/GE8HnHVdSFT++v1zti
	 mznzlyrZfjdD5oyUzq+rPB2eFCeYzERsfxUoVffFtA8Vwj64pIksf49cZZ7H9A0+n2
	 bis6RwArNK54unnx2mUs8ACqDrlkzwmX1VurfhfpVPCaCyeIoe3ByA36d0vjsHWbOW
	 l01hCUHyEfmjR9HBOSwMJH03zj1w6yrA5us8rtgdGBofdjejSjZ6rjBxUKNPgGaeFS
	 tqZcQXpCKKgu9ylX9YQC/dwTmKcVE1ntNLf+Z71HpBNunEyFNZvHOsgNg4nnmlu2Rl
	 H56OfNTz7JmmA==
Message-ID: <sashiko-outbox-286456@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: validate collation rule of view indexes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>, ntfs@lists.linux.dev
In-Reply-To: <20261223170134.74310-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261223170134.74310-1-zhuruofan.zrf@alibaba-inc.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 17:10:43 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ntfs: bypassable view-index collation check leaves stack OOB
  read reachable
- [Low] ntfs: missing Fixes trailer for commit af0db57d4293
--

commit c700beb535cb50c539f890577ae2c83bf221f765
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

> ntfs: validate collation rule of view indexes
>
> The $Reparse and $ObjId view indexes are expected to use
> COLLATION_NTOFS_ULONGS.  A corrupted index root with another collation
> rule makes the lookup path call the collation function with a key whose
> size does not match, leading to a stack-out-of-bounds read in
> ntfs_file_compare_values().
>
> Validate that extend_sys view indexes use COLLATION_NTOFS_ULONGS when
> loading the inode.
>
> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>

[Severity: Low]
This fixes the missing ir->collation_rule check in the extend_sys branch
introduced by af0db57d4293 ("ntfs: update inode operations").  Should
this include:

  Fixes: af0db57d4293 ("ntfs: update inode operations")

> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index fb8432817dfdf..bbefc631d7d17 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c
> @@ -1097,6 +1097,11 @@ static int ntfs_read_locked_inode(struct inode *vi)
>  				ntfs_error(vi->i_sb, "Indexed attribute is not zero.");
>  				goto unm_err_out;
>  			}
> +			if (ir->collation_rule !=3D COLLATION_NTOFS_ULONGS) {
> +				ntfs_error(vi->i_sb,
> +					   "View index has invalid collation rule.");
> +				goto unm_err_out;
> +			}
>  		} else {
>  			if (ir->type !=3D AT_FILE_NAME) {
>  				ntfs_error(vi->i_sb, "Indexed attribute is not $FILE_NAME.");

[Severity: High]
Can a corrupted $Reparse or $ObjId inode still bypass this check and hit
the same stack-out-of-bounds read in ntfs_file_compare_values()?

ntfs_read_locked_inode() only jumps to view_index_meta when
MFT_RECORD_IS_VIEW_INDEX is set in m->flags.  If that flag is cleared,
it jumps to no_data_attr_special_case and returns success without
inspecting AT_INDEX_ROOT.

open_reparse_index() and open_object_id_index() pass the inode from
ntfs_iget() straight to ntfs_index_ctx_get() without checking that the
view index was validated.

A later remove_reparse_index() -> ntfs_index_lookup() then reads
ir->collation_rule from the unvalidated AT_INDEX_ROOT, accepts
COLLATION_FILE_NAME, and reaches ntfs_collate_file_name(), which ignores
the key length and reads past the 12-byte stack reparse_index_key.

Enforcing the expected collation rule and index-root validation when
opening or looking up the view index, and checking key lengths in
ntfs_collate_file_name(), would close this bypass.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223170134.7431=
0-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
