Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796502341;
	b=q8JV0xQJxdRb23DGxNd56mxmMxucqaLlFr2GU7eB/RGXg4AsHSIVPRHbpYRJgjIH5wD8
	 CxgLEkkPGCFGnkMQKvEQ/VPd6IGpamW+CdZuQLD1QjttMjm7r62BQMBtU0ibaAy43vV5G
	 nSvkx+DUAkinPrZ020o8jSDu2Vpx9HAx2/z5L0+YJUnJXtQYxfMmMixSn8MM8FalIPhN1
	 bUnT/w67NpdhlDgxCUdLgrdES4JgEWd7F2t8gcZaorE2aHIbroJamxmG+MUEeo64dKG8y
	 UfQ8UPnks/pTLW6wCWBs+6WRdmp6NwxqUWN8wzSHBRKNHvkOVboauiQKRgmGfMwnVfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796502341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/7P/3EB532pPb8wIr/089E8FBh2NqIpSAe+PjLEnoUM=;
	b=dHDSB9bZJivpFFT6MZHAJ0EWzapZPEjBsB7HMPSm+0anOnebSrwQIVI8uWgmebpS7t8n
	 KXOv394YvbNn9QNf7hNNnDbLIapp/coIi56YE7aFz6Aw2p20ZDqjjhfDaKFn8+saIJJ12
	 NkBUu+PuxNC+e5hTAldIiMASjOvX551Ei9V45NqyUXpGmGV2L0omoqqKUgqOrDZM19UGb
	 Gw8793/8MxDyTfzwJ4rdaYov47Ul776rN3FJeAtl71XT6ulj0jTpjN8aRgWQm2mBo0RYR
	 ylY8S75bMgJe0s6rrricKLAPZdVfG502Fswg+0D9GWsvWp0cUPLhRiWMhA170trIoiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=COncyWTD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1B67606A332
	for <ntfs@lists.linux.dev>; Sat,  5 Dec 2026 20:25:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1B67606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=COncyWTD
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so2686085a12.1
        for <ntfs@lists.linux.dev>; Sat, 05 Dec 2026 12:25:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796502339; cv=none;
        d=google.com; s=arc-20260327;
        b=gUm9zyZg/tjxxrkeVFrCb7VCIX9Bkuugr0yRAsdDNmNVv5/Hf1R/NOPUuW3Ax2zj5I
         bx17IEzpPah9minutHgLbGIUXOfy+IJhADJ/+0FKgZOAnkeP3pd718mvd4GQUtVuBd9I
         WuPXmpWlzhI1SmO3dgQTMWhf197cE46agCvFbEP8EBlmJtGIkYt1R5ONKhfCuXc8Gsu2
         bimmfDrziKvwsXlqFAAqc5M2/Gd9FQx0Ofuxwx4fP9HTslzv+mjPqH1ipA2aHonsGtLN
         byIh32BpL5I1zw4npGw29kBRicEU5V4xQ5W5qx8eWc2qb0nzUkNOYD5vXfDaKZA5DRR7
         qrPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/7P/3EB532pPb8wIr/089E8FBh2NqIpSAe+PjLEnoUM=;
        fh=+Dj1shVCCCYJn4Rupac2Ud5HqAndtP+WJ5JlU5Cuw4Q=;
        b=sfXt5qkq7wLpbRPqh8s0/5G5nwqRSbnMVb+mq2dVX0mQZM3TjRAnFNiCrFX/+oo6tD
         x4Gak6yHcplwlqVf9jahfKyiUkirIUEAJiXqb/3H+AcOGgQEZ0w4eF4Ba2ZcBwJElfZW
         cuB3HEYBedY+qyl4CY+HXtSOlBSYXXZa+i2+J0r36MgfqAbo9bGXAfm7sBYYoQsxJnFI
         zOQOFZYDAHyOXxucnqbDXpt/tPFe8+mTgak7pvHLl+9eKwB1VCJaTAqlUzqU+RG5WhbY
         lShNr6m5ClC8kl/rbdp4cCbsak01werRS+avUhd7/dgGQeFSwcUXhOL6Zfw2b8vwEDVb
         ewmw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796502339; x=1797107139; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/7P/3EB532pPb8wIr/089E8FBh2NqIpSAe+PjLEnoUM=;
        b=COncyWTDaSjfYAln9bLqEXP3pJ9tvMlZSKzL9lboqf3kkEt03JSeLfIc+WrzWRLoYq
         1M+nn57CU9QxN68AE8lUAaZR66E2XWHCectUQgBiQQTh3fEcFf33JRA2WKSu0crwonct
         0sENgE8ZySjF0gJVT+mcNHq0CBQuN89bnpp47TIVr+wls4+zV/yIGCxg49qqS5Lri3l1
         KHJApzVVMTYvNN3cR+eY3raHPuH0/5V8LcwFq8G8Nl83sC1hFOcVc3/xB6XzbNQ78usH
         8xz9mhJO8Rii6VlH8OQFU4E48kBWecT3kZ6kdq7wD+D1WWxgNUepWkTSrKgI3+jTionG
         9Bhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796502339; x=1797107139;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/7P/3EB532pPb8wIr/089E8FBh2NqIpSAe+PjLEnoUM=;
        b=qMf+UgkfMP+ynPU2QAMxD8ewfzvb+TAGCGwrGwQy5hXgJUt4ikx9XmQlYkqTaxYKhJ
         o0a0W6ty4LRD2BK1zh8/+dWfS9fXBWDfr5Dbz+DsFZsefkIrQcF69v5YB72MmUKbG0S4
         L+v0ZJAswrTI1jdRrnMCQzpLjN7XUvfLPJdrzhLLiEfyayo0gVL6jiAr05vvH6ZyUPjj
         RaRLQuqtvJ5BO8NZ+xCt0yfA0KYjp9XZhHEHpEgb1iCmmAgUUtkpdUR0XItG+RZzqoWE
         QC8MRRuVfFpp7gBTdtqcX+f6yZoojkFC4isuaXTvk6it5TgxhVapTFyooyImsxxW/tyq
         MWIA==
X-Forwarded-Encrypted: i=1; AL+hErGimntpWfOdXeehCjEeZiDnUlARpyyQpUSmP4kxlGWAQA9Xiik77zGeHQ7F7PIHVRtTb2Pz@lists.linux.dev
X-Gm-Message-State: AB4q+uEhY113XckdEsSLdZOFisQfdjnc3s7WmWzlJyTUZbK8kUeAbOi3
	C3KHn0aRUDa8diR+psjthUk46ARr6H+21jDqk9xHw0n4JYOIvFv/2OO0pBFmpMWH6aedqzqe1q0
	dDk47ZFptO3y1UFs3aq9GTMdHDxTuEF8=
X-Gm-Gg: AZFdTZfPqjYx/k/UOSrwWnHUUNnc/wXXdmaotbrwBHqa/wQreP+7tS9JYgpf6OfIrmU
	7cjfVjem1o3nh9C5E+Y2m5k9B4Rwt7ey5QDJAh1Mo1nKWJmAM2FvApm1o2RWOoyMxHzI89C7cKy
	Vz8R1ADL+Aakgi32HUi5W1aPNTkCG6sqzvpFWeHGFb4Eh+pvX3pGpDfAU+oznMVIoMZQ3C+qIll
	Y6SCd7SK09Q15meOo7sUp3sAYGn1LTqjbAAnxPn5j60DgTG6ljqrchhQAACXXb4WWNcl20UOWth
	wY64mWOPlac7QWiJWpRodr/qYvXqon4miD/w44OuKF2Fv7LPoWCBy6pSBpWjwAIEajyqqbwntl3
	9Rw5gn2xnnGmxHzK2RQuiI8889KpFfF5LOvkd7BmtMPm6/29+Tkr4cH971UDNu3BMR8zZ5Ao=
X-Received: by 2002:a05:6402:234b:b0:6bc:df72:a575 with SMTP id
 4fb4d7f45d1cf-6bcdf72b008mr1322558a12.12.1796502339260; Sat, 05 Dec 2026
 12:25:39 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-11-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-11-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 21:25:27 +0100
X-Gm-Features: Aa3M54qzTN2fyZ5QmZ34rEb_wUZfHEQQ3UD8UERuHaH5fGIsoJ5CsUB-S7zpnH8
Message-ID: <CAOQ4uxhjfDp-dbu_BBQTqCz7jW8FLEXaGUfWnOHGai3j3_H8Pw@mail.gmail.com>
Subject: Re: [PATCH v5 10/12] ntfs: switch from flags to xflags in ntfs_fileattr_get/set()
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> Switch ntfs_fileattr_get() and ntfs_fileattr_set() to use FS_XFLAG_*
> xflags instead of FS_*_FL flags.
>
> Add macros for NTFS specific RW and RO xflags.
>
> Add fileattr_fsx_ok() helper to let filesystems that support xflags
> check for unsupported xflags and value fields being passed.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>

This is nice :)

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

> ---
>
> The robot suggested the _ok suffix and it works very well IMO.
>
>
>  fs/ntfs/file.c           | 48 ++++++++++++++++++++++------------------
>  include/linux/fileattr.h | 30 +++++++++++++++++++++++++
>  2 files changed, 56 insertions(+), 22 deletions(-)
>
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 7882e256133e..68e66e7912ca 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -150,6 +150,11 @@ int ntfs_file_release(struct inode *vi, struct file =
*filp)
>         return 0;
>  }
>
> +#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
> +                       FS_XFLAG_CASEFOLD)
> +#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
> +                       FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)
> +
>  /*
>   * ntfs_fileattr_get - inode_operations::fileattr_get
>   * @dentry: dentry to report the flags of
> @@ -159,27 +164,27 @@ int ntfs_fileattr_get(struct dentry *dentry, struct=
 file_kattr *fa)
>  {
>         struct inode *vi =3D d_inode(dentry);
>         struct ntfs_inode *ni =3D NTFS_I(vi);
> -       u32 flags =3D 0;
> +       u32 xflags =3D 0;
>
>         if (NVolShutdown(ni->vol))
>                 return -EIO;
>
>         if (NInoCompressed(ni) || NInoWofCompressed(ni))
> -               flags |=3D FS_COMPR_FL;
> +               xflags |=3D FS_XFLAG_COMPR;
>         if (NInoEncrypted(ni))
> -               flags |=3D FS_ENCRYPT_FL;
> +               xflags |=3D FS_XFLAG_ENCRYPT;
>         if (vi->i_flags & S_IMMUTABLE)
> -               flags |=3D FS_IMMUTABLE_FL;
> +               xflags |=3D FS_XFLAG_IMMUTABLE;
>         if (vi->i_flags & S_APPEND)
> -               flags |=3D FS_APPEND_FL;
> +               xflags |=3D FS_XFLAG_APPEND;
>         if (vi->i_flags & S_NOATIME)
> -               flags |=3D FS_NOATIME_FL;
> +               xflags |=3D FS_XFLAG_NOATIME;
>         if (ni->linuxflags & NTFS_LINUXFLAGS_NODUMP)
> -               flags |=3D FS_NODUMP_FL;
> +               xflags |=3D FS_XFLAG_NODUMP;
>         if (!NVolCaseSensitive(ni->vol))
> -               flags |=3D FS_CASEFOLD_FL;
> +               xflags |=3D FS_XFLAG_CASEFOLD;
>
> -       fileattr_fill_flags(fa, flags);
> +       fileattr_fill_xflags(fa, xflags);
>         return 0;
>  }
>
> @@ -207,8 +212,7 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, =
struct dentry *dentry,
>  {
>         struct inode *vi =3D d_inode(dentry);
>         struct ntfs_inode *ni =3D NTFS_I(vi);
> -       u32 allowed =3D FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL |
> -                     FS_NOATIME_FL;
> +       u32 allowed =3D NTFS_RW_XFLAGS;
>         u32 readonly =3D 0;
>         u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
>         unsigned int new_fl =3D 0;
> @@ -219,43 +223,43 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap=
, struct dentry *dentry,
>         if (err)
>                 return err;
>
> -       if (fileattr_has_fsx(fa))
> +       if (!fileattr_fsx_ok(fa, NTFS_RW_XFLAGS | NTFS_RO_XFLAGS))
>                 return -EOPNOTSUPP;
>
>         /* chattr passes the unchanged read-only flags back to us too. */
>         if (NInoCompressed(ni) || NInoWofCompressed(ni))
> -               readonly |=3D FS_COMPR_FL;
> +               readonly |=3D FS_XFLAG_COMPR;
>         if (NInoEncrypted(ni))
> -               readonly |=3D FS_ENCRYPT_FL;
> +               readonly |=3D FS_XFLAG_ENCRYPT;
>         if (fa->flags_valid &&
> -           ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL)))
> +           ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENC=
RYPT)))
>                 return -EOPNOTSUPP;
>         allowed |=3D readonly;
>
>         /* Case folding is a read-only, mount-wide property. */
>         if (!NVolCaseSensitive(ni->vol))
> -               allowed |=3D FS_CASEFOLD_FL;
> -       if (fa->flags & ~allowed)
> +               allowed |=3D FS_XFLAG_CASEFOLD;
> +       if (fa->fsx_xflags & ~allowed)
>                 return -EOPNOTSUPP;
>
>         forced_immutable =3D ntfs_is_forced_immutable(vi);
> -       if (!(fa->flags & FS_IMMUTABLE_FL) && forced_immutable)
> +       if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
>                 return -EPERM;
>
> -       if (fa->flags & FS_IMMUTABLE_FL) {
> +       if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
>                 new_fl |=3D S_IMMUTABLE;
>                 /* Do not persist an immutable bit derived from the mount=
. */
>                 if (!forced_immutable ||
>                     (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
>                         linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
>         }
> -       if (fa->flags & FS_APPEND_FL) {
> +       if (fa->fsx_xflags & FS_XFLAG_APPEND) {
>                 new_fl |=3D S_APPEND;
>                 linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
>         }
> -       if (fa->flags & FS_NODUMP_FL)
> +       if (fa->fsx_xflags & FS_XFLAG_NODUMP)
>                 linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
> -       if (fa->flags & FS_NOATIME_FL) {
> +       if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
>                 new_fl |=3D S_NOATIME;
>                 linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
>         }
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 4779aaf81b9f..d62b1cafea84 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -99,6 +99,36 @@ int copy_fsxattr_to_user(const struct file_kattr *fa, =
struct fsxattr __user *ufa
>  void fileattr_fill_xflags(struct file_kattr *fa, u32 xflags);
>  void fileattr_fill_flags(struct file_kattr *fa, u32 flags);
>
> +/**
> + * fileattr_fsx_ok - check if fileattr flags and values are supported
> + * @fa:                pointer to the input request
> + * @supported: bitmask of supported FS_XFLAG_* xflags
> + *
> + * Used in ->fileattr_set() by filesystems that support setting xflags b=
ut do
> + * not support masks.
> + *
> + * Return: false if @fa contains xflags not present in @supported or if =
any
> + * value field is non-zero while its xflag is not in @supported, true
> + * otherwise.
> + */
> +static inline bool fileattr_fsx_ok(const struct file_kattr *fa,
> +                                  const u32 supported)
> +{
> +       if (fa->fsx_xflags & ~supported)
> +               return false;
> +
> +       if (fa->fsx_extsize && !(supported & FSX_EXTSIZE_MASK))
> +               return false;
> +
> +       if (fa->fsx_projid && !(supported & FS_XFLAG_PROJID))
> +               return false;
> +
> +       if (fa->fsx_cowextsize && !(supported & FS_XFLAG_COWEXTSIZE))
> +               return false;
> +
> +       return true;
> +}
> +
>  /**
>   * fileattr_has_fsx - check for extended flags/attributes
>   * @fa:                fileattr pointer
> --
> 2.56.1.dirty
>
