Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604565;
	b=n1zmoBIiQ+Ty/llg/KhYMOc2ihTSSE8NNGTBlIbGMl/u5KJRYy9yW6DUaEA+znexkuZD
	 RHGPvfwLps1tpU8F1WfGVZZgjg682K68/5V6ZpXKZ2a7qiyYBKWGR1mGDAdzy6dwxDVld
	 33ycdxzLHH1qaDI8dWfLIjgFenWXSeFBTfdU+LTAabn7rxeIyS0G5vb7G3ulmG3/RCBVk
	 c//NGO1zSlCl7yyZ4y8nxQZDHG/tUp4LAvKw5u+EXYyJn5Vi/iFQpDIqToTij99MpapQ7
	 cLHwqJR8EzFkTPDC1GIZkH5doVT8fPpLh0EYVVnihSjaKl5ZcMtK+HbSOlx08V2Ef/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604565;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jtXhxhe21O214eQkPyPKeM5n4Ykzg5D9JeGwlN6i3ZM=;
	b=Yrikaz2NivU0tw4guLKh3aN3iJo/NB+b3Z1XsTdBjyw8pluA4nfEAiT+q9WzgNFhpIVX
	 BDaY9BosCvxNoj37uGiRZI2NQg2u/ajO+fu5Bgb9O3EgH3CZTRN868PYoKu4V6R92CcG3
	 ZHwdDo0gUugyUvpmjHGnepOrHPKhxOjmJo3W0iwzebW8HhcstvpifAnUBMPs/v3L6agdi
	 YaO1i6ylTmwWCMmPqT5B6HiD51/69t7zuDb0O6pfCB5AWlc2hxVzTeGw6Mdc2cK0N1CgP
	 /d6aF/nkUFFDrqqCPqg4wpvxN5NJxY3IB1e5hxjag7Ex+J3ZaLXpxnyGCfJTP3cME8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRprOCpV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EC4C606A32D
	for <ntfs@lists.linux.dev>; Fri, 18 Dec 2026 14:36:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRprOCpV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC75A1F000DB;
	Fri, 18 Dec 2026 14:36:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797604565;
	bh=jtXhxhe21O214eQkPyPKeM5n4Ykzg5D9JeGwlN6i3ZM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IRprOCpV46e6QE6YjkEQXpFYtBdute842uBPK1lvHYlaulu86NhyXSJhZECP4qxWP
	 Cy3aVof4xfhYHyGRFRZWHbIcp8aOqbEgCm/PRlYJwV5tcveOeaDsM8KEgxUOXhsU73
	 mRCPLspf/0XQ02BPUggyhZUCcvPqCF8DaxNgGyBTW+XWLIcRn38vEzSajq1i6mCPMP
	 xWHSC9/97zPCYIBwb+aPj7ySgkfg74LTQxAYffW5lnKuoUKHxOCkDAnQprFIK4n5v2
	 yqeSOMUu4B2ks368f+TUbesAA0ONbKGlvJvwMfkoGTnQ0RchvAaAyehHyDSzAqBSfW
	 rp5ZjJpUgxgWg==
Message-ID: <sashiko-outbox-277941@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: strip directory set-id bits from named streams
Reply-To: sashiko-reviews@lists.linux.dev
To: "Forest Huang" <foresthhys@163.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261218142114.154851-1-foresthhys@163.com>
References: <20261218142114.154851-1-foresthhys@163.com>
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
Date: Fri, 18 Dec 2026 14:36:04 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: ntfs_stream_setattr_common() clobbers or injects
  directory set-ID bits
- [Low] ntfs: ntfs_stream_mode_from_base() retains set-ID on
  regular-file streams
--

commit c23b6782726f583d4decc708269a1be579c90bf7
Author: Forest Huang <foresthhys@163.com>

ntfs: strip directory set-id bits from named streams

This commit adds ntfs_stream_mode_from_base() to clear S_ISUID and S_ISGID
when deriving a named stream's mode from a non-regular base inode, and uses
it in attribute inode initialization, stream refresh, and stream getattr.

> diff --git a/fs/ntfs/named_stream.c b/fs/ntfs/named_stream.c
> index e3e745556ce78..450ce25a66fe6 100644
> --- a/fs/ntfs/named_stream.c
> +++ b/fs/ntfs/named_stream.c

[ ... ]

> @@ -863,7 +863,7 @@ static int ntfs_stream_getattr(const struct mnt_idmap=
 *idmap,
>  		stat->attributes |=3D STATX_ATTR_APPEND;
>  	stat->attributes_mask |=3D STATX_ATTR_COMPRESSED | STATX_ATTR_ENCRYPTED=
 |
>  			STATX_ATTR_IMMUTABLE | STATX_ATTR_APPEND;
> -	stat->mode =3D (stat->mode & ~S_IFMT) | S_IFREG;
> +	stat->mode =3D ntfs_stream_mode_from_base(base_vi->i_mode);
> =20
>  	if (request_mask & STATX_DIOALIGN) {
>  		unsigned int align =3D

[Severity: Medium]
Does this asymmetry with ntfs_stream_setattr_common() cause chmod on a
directory's named stream to clear or inject directory set-ID bits?

ntfs_stream_getattr() now hides S_ISUID and S_ISGID on streams of
non-regular base inodes, while ntfs_stream_setattr_common() still copies
the mode straight back to the base inode:

fs/ntfs/named_stream.c:ntfs_stream_setattr_common() {
    ...
	else if (base_attr.ia_valid & ATTR_MODE)
		base_attr.ia_mode =3D (base_attr.ia_mode & ~S_IFMT) |
				(base_vi->i_mode & S_IFMT);
    ...
}

A read-modify-write chmod such as chmod g-w dir:stream reads the sanitized
mode and writes it back, silently clearing S_ISGID on the base directory
and breaking group inheritance.  Conversely, chmod 04755 dir:stream sets
S_ISUID on the base directory even though the stream strips it.

When !S_ISREG(base_vi->i_mode), ntfs_stream_setattr_common() could preserve
base_vi->i_mode & (S_IFMT | S_ISUID | S_ISGID).

> diff --git a/fs/ntfs/stream.h b/fs/ntfs/stream.h
> index 6d741102b5244..27c045391df1b 100644
> --- a/fs/ntfs/stream.h
> +++ b/fs/ntfs/stream.h
> @@ -14,6 +14,22 @@ struct ntfs_stream_path {
>  	unsigned int stream_len;
>  };
> =20
> +/*
> + * Compute the VFS mode of a named-stream inode from its base inode mode.
> + *
> + * Named streams are regular files, but directory-inert set-ID bits on a
> + * non-regular base must not become active regular-file privilege bits. =
Only a
> + * regular-file base can contribute regular-file set-ID semantics.
> + */
> +static inline umode_t ntfs_stream_mode_from_base(umode_t base_mode)
> +{
> +	umode_t mode =3D (base_mode & ~S_IFMT) | S_IFREG;
> +
> +	if (!S_ISREG(base_mode))
> +		mode &=3D ~(S_ISUID | S_ISGID);
> +	return mode;
> +}
> +
>  int ntfs_check_bad_windows_name(struct ntfs_volume *vol,
>  		const __le16 *name, unsigned int name_len);
>  int ntfs_check_stream_name(const __le16 *name, unsigned int name_len);

[Severity: Low]
Should ntfs_stream_mode_from_base() strip S_ISUID and S_ISGID
unconditionally instead of preserving them for regular-file bases?

With the !S_ISREG(base_mode) guard, setting set-ID bits on a regular file
(for example, chmod 4755 file) gives active set-ID execution privileges to
every alternate data stream attached to it.  Those streams are separate
payloads invisible to readdir(), ls, and find -perm /6000.

Computing (base_mode & ~(S_IFMT | S_ISUID | S_ISGID)) | S_IFREG drops the
branch and ensures hidden streams never execute with inherited set-ID
privileges.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218142114.1548=
51-1-foresthhys@163.com?part=3D1
