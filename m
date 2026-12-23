Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798049540;
	b=H3BG3I7YIVYf1iPARpQi61cwpKn0pqFMhV1dKuFHn6HICmvoNPoCtWKC01qxCKsncljW
	 AsehHIbE4Pc3HeaP9ID4/kdPz/2rz3gSH+GeL/fLObX4aPjq3ySN7L8XGIfVaZ9HmRr8Z
	 QZsvjY0fhSH4fI5lp+tgkEzHZD4/jagJMusfkl9PQBXRxglGazGcjrbASoOfzgY9U9xQ9
	 lHHBR+jlrxAS5T5yc9zKww+15RQNMyr1C8Wj2d/MjAx3eCIlft/NxdXvff0T8NbhgsGEJ
	 +qvfPcBtCQPkFGeAIifBxLqHmvg2zmumlnM0tUljXjVr04LFgin964o5uw2/HXYlXiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798049540;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=84QUjWXZPNcOIulJiJX/LEfAfBjEcO4dszT5fEZe7E8=;
	b=mzQq6fBNwWbotV/20LAePwI+9rHaxSLfkpA6aFYMqJV44eGAuz0g3240VulBGwqQzVv2
	 9OzArHg11EKtTolncQtXGq/ZXSeXWOcXno1cT0ex7s3oHPz4YRjYEumLajE5+fRQCUx/A
	 gQQ/DVT91PPmkXHUyplI5iIWyI9wLnHeS97noPwm41K46JCXyRUtSYTm/CeQCpbhzZa6L
	 bfwngMO3vNBuUFJxsKIJzcsNFqnlJfTyqoB3i/hAdGSYRtUimjF8IjAJJTUIHqwfnpS21
	 qvNImVW7PctklW89u+X7vbY+/eVCKpDRiRSty8kgJZdLUxwGW3HjUxWTNp4/7+t0E1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJvkRR0O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C066606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 18:12:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJvkRR0O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E97D01F000DA;
	Wed, 23 Dec 2026 18:12:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798049540;
	bh=84QUjWXZPNcOIulJiJX/LEfAfBjEcO4dszT5fEZe7E8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=oJvkRR0OLkzyEn9Mm6xY5Drf5UApZ6gl9e1bTgdaQi9RebKfLXWMsCTNCzlEUhAFf
	 0UEqSSP9CRrc+YygYeNfICGchtxLoyR86DE1NAzg9GpobewfYhVgPMvJQlX2zyqyik
	 ne8ZcqzugPSmb0lvsC5m/dEFNaGV+SckiBclxIk/X0P8G3Mi5tKWgiOhEc4p3qh4/0
	 y3aNuU76+T/EjStZg+5UABBezCK2e+Sgh4eJaiy0HclUsh72+Jrnwkcd11sWImSkYY
	 zhE6Nsi2RQmwV+Kz9wT90Syo/cVtDvHR7N25PeAm5xpjshx1L3NFRi8JHM7UVYkkEb
	 BD8fW2Geq28Cw==
Message-ID: <sashiko-outbox-286523@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ntfs: validate collation rule of view indexes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>, ntfs@lists.linux.dev
In-Reply-To: <20261223175902.94032-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261223175902.94032-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Wed, 23 Dec 2026 18:12:19 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ntfs: bypassable view-index validation leaves OOB reads
  reachable
- [High] ntfs: ntfs_collate_file_name() only checks header size, not
  file_name_length
- [Medium] ntfs: stale -ENOENT returned instead of -EIO on missing
  view-index flag
- [Low] ntfs: stale unused parameter comment in ntfs_collate_file_name()
--

commit d927dd1deebe3be224d9cd06903603df00519b7a
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

ntfs: validate collation rule of view indexes

This commit validates that $Reparse and $ObjId view indexes use
COLLATION_NTOFS_ULONGS and have MFT_RECORD_IS_VIEW_INDEX set when loading
the inode, and rejects keys shorter than a file_name_attr header in
ntfs_collate_file_name().

> diff --git a/fs/ntfs/collate.c b/fs/ntfs/collate.c
> index 5417288c58256..8a7f168fdf81c 100644
> --- a/fs/ntfs/collate.c
> +++ b/fs/ntfs/collate.c
> @@ -100,6 +100,10 @@ static int ntfs_collate_file_name(struct ntfs_volume=
 *vol,
>  {
>  	int rc;
> =20
> +	if (data1_len < offsetof(struct file_name_attr, file_name) ||
> +	    data2_len < offsetof(struct file_name_attr, file_name))
> +		return -EINVAL;
> +
>  	rc =3D ntfs_file_compare_values(data1, data2,
>  				      true, IGNORE_CASE, vol->upcase, vol->upcase_len);
>  	if (!rc)

[Severity: High]
Can ntfs_collate_file_name() still read out of bounds when file_name_length
exceeds data1_len or data2_len?

This check only bounds the 66-byte fixed header, while
ntfs_file_compare_values() -> ntfs_collate_names() reads file_name_length
UTF-16 code units beyond it.

During inode writeback, ntfs_inode_sync_filename() opens
fn->parent_directory without checking S_ISDIR().  On a non-directory inode
with an unvalidated $I30 index root, an entry at the end of the MFT record
with key_length =3D=3D 66 and file_name_length =3D=3D 255 reads past the bu=
ffer.

Checking offsetof(struct file_name_attr, file_name) +
fn->file_name_length * sizeof(__le16) <=3D data_len here would also require
ntfs_inode_sync_filename() to pass the attribute's value_length instead of
sizeof(struct file_name_attr).

[Severity: Low]
This isn't a bug, but the comment right above ntfs_collate_file_name() still
marks @data1_len and @data2_len as "(unused)" even though both are now
validated here.

> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index fb8432817dfdf..1003753369aac 100644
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
Can a crafted image bypass this view-index validation in
ntfs_read_locked_inode() and still reach ntfs_index_lookup() with an
unvalidated $R or $O index root?

If $Reparse or $ObjId has an unnamed AT_DATA attribute, the AT_DATA lookup
succeeds and skips view_index_meta completely.  Neither open_reparse_index()
nor open_object_id_index() checks that the inode validated the expected view
index, and ntfs_index_lookup() accepts any supported ir->collation_rule.

Because ntfs_index_lookup() skips ntfs_index_entries_inconsistent() and
block-size checks, ntfs_ie_lookup() passes an unvalidated ie->key_length to
ntfs_collate(), allowing out-of-bounds reads past the MFT record.

An unvalidated ie->length or ir->index_block_size can also read before ie in
ntfs_ie_get_vcn() or pass an unbounded size to kvzalloc().  Separately,
ntfs_read_locked_index_inode() copies ir->collation_rule without checking it
against ni->name.

Validating the opened view index in open_reparse_index() and
open_object_id_index(), and checking the collation rule, index entries, and
block size in ntfs_index_lookup() and ntfs_read_locked_index_inode(), would
close these bypasses.

> @@ -1196,16 +1201,20 @@ static int ntfs_read_locked_inode(struct inode *v=
i)
>  			 */
>  			extend_sys =3D ntfs_is_extended_system_file(ctx);
>  			if (extend_sys > 0) {
> -				if (m->flags & MFT_RECORD_IS_VIEW_INDEX) {
> +				if (extend_sys =3D=3D 2 || extend_sys =3D=3D 3) {
> +					if (!(m->flags & MFT_RECORD_IS_VIEW_INDEX)) {
> +						ntfs_error(vi->i_sb,
> +							"View index inode is not marked as a view index.");
> +						goto unm_err_out;
> +					}
>  					if (extend_sys =3D=3D 2) {
>  						name =3D reparse_index_name;
>  						name_len =3D 2;
> -						goto view_index_meta;
> -					} else if (extend_sys =3D=3D 3) {
> +					} else {
>  						name =3D objid_index_name;
>  						name_len =3D 2;
> -						goto view_index_meta;
>  					}
> +					goto view_index_meta;
>  				}
>  				goto no_data_attr_special_case;
>  			}

[Severity: Medium]
Does jumping to unm_err_out here return a stale -ENOENT instead of -EIO?

At this point err still holds -ENOENT from the failed unnamed AT_DATA
lookup, and unm_err_out only sets err =3D -EIO when !err.  Callers such as
ntfs_lookup() will then propagate -ENOENT instead of -EIO, misreporting
on-disk corruption as a missing file.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223175902.9403=
2-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
