Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796502121;
	b=C9iLU6EPPvyKtMuBiQcfCqiNpCA7Bu5mXcnx/BmFkUB+KZWjMUBvFYNOoPuApLzPxUEA
	 klGdEkmcTqavYc9CO3STLfBFYQ5QJPQIeGgtGjPc/necWcONiUDmo3YMOdwLlEkWDa4PG
	 PcjP4fW/pAiU0kHj/3F0S22FcdXNC1uMFJ3x3H5SE5VeBNwDn2ojd97I0W+8quklRMYrQ
	 T6ibAfzRxkh8hrUJUGRSJEQT5DZRfmT6O0WzvQrYFtujcYC/sGYTSauto6rtNDk2bF7WC
	 nnA7gT/PXHiPJBnGhlwaEBf2mp1ovokcKhvvfPhY4eQ0wc4qsFIZjcAufExlB3FuiBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796502121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SqY1fLNQroQMU6IBPv4AHuZNZ4eYKrX5ysnyM+UNwfc=;
	b=GWVqFNE3H0tuEHCz3lz4i9X1I+ZaF6q0JTT2q3VqqCpbhmZAmVyGbI6iw7zTDQ5myQWD
	 xR/yv+3gQ6XUfLadR0LyVNygjnpB6PjjjpBLV6zjPcObhA1TuHJEBFZwNRASa+aLMSenv
	 H5oyGY3cGZLIPePSzZ3LldRzyzRia+LRiy/aLk11L2C+TWRZhROGLFVkbHRb1CYWDQ8Ny
	 F1XB1VharYYzhtOXwe4VVpURhFhYyexiXFJGTlGORf98IT+L8JdiFC1AmYwCHgvRlLOfT
	 ylkSjjxhRJMfbxwoZpnK99jl1n1AiJ9/j4LUlM9r5uc5Mq49Eg82tOMHyX5D0BTmX0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iP117zUv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9360F606A333
	for <ntfs@lists.linux.dev>; Sat,  5 Dec 2026 20:22:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9360F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iP117zUv
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so2544084a12.2
        for <ntfs@lists.linux.dev>; Sat, 05 Dec 2026 12:22:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796502119; cv=none;
        d=google.com; s=arc-20260327;
        b=buRjYtuVm04yUz/7bt4yKhsTBw6GYJajJyygO72RQVlpV4CogroTwOMlCUS9OUxEFe
         jkRBYPvZimcUVHVqgUoF3XPeYnEdk5pvddmd8Tk0HPhC3msLpNwlDB8XwLBw7nJU9IHy
         pTM40WsrFQoTlVtoe4g2qfoik6xgWQIETJ0XuWHeqZn+DAlKbW00v6zBvfOJztDbsQpy
         7wvzfACz3Db9VOfSpMFhAotrSo1sl2T8b+u0jTiIMZ+jCvgtN9rIg3bm1Q1pyot+5AI0
         l+Kk+3D11Y1ZlqrQFnUxd0WS51bQf7KQ3Df+sLIMBJu/3OwLsJvlQfdpGu2H8Ea/qU/n
         drpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SqY1fLNQroQMU6IBPv4AHuZNZ4eYKrX5ysnyM+UNwfc=;
        fh=R2crTVj/GjKcWcAal+dyEi1ngwET8XnIDP+lke92Rxw=;
        b=L2/GygSCGIZf87v7pVCuECcwwLWd7iPpnbvePSd/VzkrolyMR+mtBWV/IiKpwuw+rp
         v4/Sp9cKWlH4uQMx7gV6hQ8FqwZGnuq6R1YLIq0peLtKgfTW21b6RJ8RJpFupDXI0Vtx
         81aR4mFO88r1E3+xZ0kFroz1f4VChICOXfoWlJ+KK1MmNN3SZqc9WvucKeSKZ/GNt5Us
         B1EIJ5cWz07snRrc2PALNVSQ2ALmi4THvexEMl2TJ3J0YErc9gxa2+Mgsq4xp2ftKO4u
         rY6k7v+adYWh8SR9HHeRNknpugMrqHsdQIC1XH49VuW+y8Kvz1+9ZGkcFpWvjbbAPrKv
         Aj+w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796502119; x=1797106919; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SqY1fLNQroQMU6IBPv4AHuZNZ4eYKrX5ysnyM+UNwfc=;
        b=iP117zUvmgT+XHVzP2ELLgPNT9gOr37G0OQguNqbdOvbBGHAqYwRuxnU8KsqfPWDZd
         bDCmN+uXezgW1fHQBCss8m89QTS00bqL/poDBHOBneE9scMcqlMh08J0r6NsKcpdCNs9
         nX+/2DLEala12q2d5M75pGI/XNgBZtaEWt/JlUgmTyg4yEwhvGtfNmJox1X4Okjxj1lI
         4qirftg6LPXe7dMa24c3otcfB425wulXPpK0BXgfTSiZtlXk8/FRHMAOlfOZh3c2VU1L
         9d5Ghk80Y3dEr33g1FM6bl6ll9ZHubX4hDwNU815oiOjiqxkYIl8rjXW+4x+gJS8CkDM
         Xl8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796502119; x=1797106919;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SqY1fLNQroQMU6IBPv4AHuZNZ4eYKrX5ysnyM+UNwfc=;
        b=f3i5juBBUS5RwqtVcbkFby/eYt8GRH+t+w4lgNl6JqTefYDkC+0u5W4BFohMggldDI
         lnGqF2LnTorsZVcNsaISKAL66/enVhnTOf1r746tuedaeKq10e5on89COVwf/vrA6AQv
         Z/d6LkGSsTDT9iXPSYGttsSv+uYv42daC+pVUvjkDZTNCwkrmxLKguLDNvsukkbCaJlf
         Ha3qo7X9joxof1jQB0LqtYgozojblWtFfstOlbYir3AkbjMdzZ0C78WN7Wpcr3Spp7MG
         3VCusNTxC/JlW1CXvPO09z2+3pFuU5SjhzeUHWWV/pqtsVLDP8A8Puv3f0FAsaRqZSTE
         Lvww==
X-Forwarded-Encrypted: i=1; AL+hErFgTNodfeH3N/X3MIjra0nu0CWm8+KrO+Okbuf9ADtBsck5AcCf7ouCDF8eIbHWh5xNvCNl@lists.linux.dev
X-Gm-Message-State: AB4q+uEQbUx5wQr7Oo7V8xXewTmmccP2dxypd7H07ebAFk3WJ5+LLjgP
	c7TPV1Q8hno8e5RG0x9oE1298BXzyd45tcywvaKxwsUcrdq/GQQYT/9R2btvt0plTwZdOfy4qJr
	pV5t1crDTMZwrshCVAjnZO/9kZteRU8g=
X-Gm-Gg: AZFdTZeY/wwlVfEKkbl4CQJD8/XKCnkZdCGOuAK+t/CPXmtIoHFz5LhIqkl1sNl7oQL
	dX4hCHr+9Wpz3FNlBSpvJlK4y8bWd7rACoSoLnzP5xF4sc4DKdym2YtOcFxuXgK3GKH65bV4NTz
	JquvAo8Wv8Sk9EVFwszWTTwvTgqLzwKB4P4u5+yHyJ28jmhRAZsxXziJ4yjagP628IwiqP2W4G+
	eIvdo5bg1FuMlZxSlMq+C+Lm44YQG25fJsmJFs8SLjltEEmcO8SgXtJ8li5LUKBbH/v3d/r8viS
	XJ4xBulKKYhztYgrNkQgOojcCN+6LAeSdvqmZu0NFX8cpTUbBNUoe4g+ltJeh2ixlWdNkrhg8dh
	amjvSQSGhSWEim8BuZUI48gC8DJx6IyZ1MTmOG1r+5fCdkafbRFR9lS7+hnEvAy5ytJcujQ==
X-Received: by 2002:a05:6402:c9e8:b0:6bb:13af:f613 with SMTP id
 4fb4d7f45d1cf-6bcc173d793mr3693507a12.36.1796502118783; Sat, 05 Dec 2026
 12:21:58 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-10-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-10-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 21:21:46 +0100
X-Gm-Features: Aa3M54qU6mDe2DsbqovOgF1sIeGPM_dEgsX3WoZ8IwCL_f1Nsw6bxJnEXsNOUuQ
Message-ID: <CAOQ4uxiFsxiLx6ZwFvEhSVN9v9rykc6f=U_thFTJ05Me-Dn8qQ@mail.gmail.com>
Subject: Re: [PATCH v5 09/12] fs,ntfs: advertise COMPR/ENCRYPT xflags in file_getattr()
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
> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT and update
> fileattr_fill_*() helpers so file_getattr() and FS_IOC_FSGETXATTR
> advertise them too, in preparation for upgrading ntfs to the masks
> API ([1] and newer versions).
>
> Since FS_COMPR_FL is read-write only with FS_IOC_SETFLAGS for some
> filesystems, put it in FSX_RDONLY_MASK but not in FSX_COMMON,
> following the FS_XFLAG_CASEFOLD example.
>
> Since FS_ENCRYPT_FL is read-only with both FS_IOC_SETFLAGS and
> FS_IOC_FSSETXATTR/file_setattr(), put it in both FSX_RDONLY_MASK and
> FSX_COMMON, following the FS_XFLAG_VERITY example.
>
> Since during FS_IOC_FSSETXATTR and file_setattr() (without masks) the
> VFS strips these new xflags (because they're both in FSX_RDONLY_MASK),
> ntfs sees this as a change on already compressed or encrypted files and
> rejects the operation. Fix this by checking for fa->flags_valid.
>
> Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com=
/ [1]
> Reviewed-by: Amir Goldstein <amir73il@gmail.com>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>
> Amir, I kept your RVB since I just copy pasted your change, but tell me
> if I should've dropped it.

It's fine
thanks,
Amir.

>
> Thanks.
>
>  fs/file_attr.c           | 8 ++++++++
>  fs/ntfs/file.c           | 3 ++-
>  include/linux/fileattr.h | 9 +++++----
>  include/uapi/linux/fs.h  | 2 ++
>  4 files changed, 17 insertions(+), 5 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 7ca19364d8c9..fe420e350bc7 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -39,6 +39,10 @@ void fileattr_fill_xflags(struct file_kattr *fa, u32 x=
flags)
>                 fa->flags |=3D FS_VERITY_FL;
>         if (fa->fsx_xflags & FS_XFLAG_CASEFOLD)
>                 fa->flags |=3D FS_CASEFOLD_FL;
> +       if (fa->fsx_xflags & FS_XFLAG_COMPR)
> +               fa->flags |=3D FS_COMPR_FL;
> +       if (fa->fsx_xflags & FS_XFLAG_ENCRYPT)
> +               fa->flags |=3D FS_ENCRYPT_FL;
>  }
>  EXPORT_SYMBOL(fileattr_fill_xflags);
>
> @@ -71,6 +75,10 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 fl=
ags)
>                 fa->fsx_xflags |=3D FS_XFLAG_VERITY;
>         if (fa->flags & FS_CASEFOLD_FL)
>                 fa->fsx_xflags |=3D FS_XFLAG_CASEFOLD;
> +       if (fa->flags & FS_COMPR_FL)
> +               fa->fsx_xflags |=3D FS_XFLAG_COMPR;
> +       if (fa->flags & FS_ENCRYPT_FL)
> +               fa->fsx_xflags |=3D FS_XFLAG_ENCRYPT;
>  }
>  EXPORT_SYMBOL(fileattr_fill_flags);
>
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 50be49f4c913..7882e256133e 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -227,7 +227,8 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, =
struct dentry *dentry,
>                 readonly |=3D FS_COMPR_FL;
>         if (NInoEncrypted(ni))
>                 readonly |=3D FS_ENCRYPT_FL;
> -       if ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL))
> +       if (fa->flags_valid &&
> +           ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL)))
>                 return -EOPNOTSUPP;
>         allowed |=3D readonly;
>
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 3a8a00545686..4779aaf81b9f 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -11,17 +11,17 @@
>  /*
>   * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either=
 UAPI
>   * flavor. They must NOT include flags that are read-write via one API f=
lavor
> - * and read-only in another (e.g. CASEFOLD).
> + * and read-only in another (e.g. CASEFOLD, COMPR).
>   */
>  #define FS_COMMON_FL \
>         (FS_SYNC_FL | FS_IMMUTABLE_FL | FS_APPEND_FL | \
>          FS_NODUMP_FL | FS_NOATIME_FL | FS_DAX_FL | \
> -        FS_PROJINHERIT_FL | FS_VERITY_FL)
> +        FS_PROJINHERIT_FL | FS_VERITY_FL | FS_ENCRYPT_FL)
>
>  #define FSX_COMMON \
>         (FS_XFLAG_SYNC | FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
>          FS_XFLAG_NODUMP | FS_XFLAG_NOATIME | FS_XFLAG_DAX | \
> -        FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY)
> +        FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY | FS_XFLAG_ENCRYPT)
>
>  /*
>   * Read-only xflags via FS_IOC_FS[GS]ETXATTR and file_[gs]etattr().
> @@ -29,7 +29,8 @@
>   */
>  #define FSX_RDONLY_MASK \
>         (FS_XFLAG_PREALLOC | FS_XFLAG_HASATTR | FS_XFLAG_VERITY | \
> -        FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING)
> +        FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING | FS_XFLAG_ENCRYP=
T | \
> +        FS_XFLAG_COMPR)
>
>  /* Flags to indicate valid value of fsx_ fields */
>  #define FSX_VALUES_MASK \
> diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
> index 337bb00b0e64..54d970dd30dc 100644
> --- a/include/uapi/linux/fs.h
> +++ b/include/uapi/linux/fs.h
> @@ -295,6 +295,8 @@ struct file_attr {
>  #define FS_XFLAG_CASEFOLD      0x00040000      /* case-insensitive looku=
ps */
>  #define FS_XFLAG_CASENONPRESERVING 0x00080000  /* case not preserved */
>  #define FS_XFLAG_PROJID                0x00100000      /* project ID */
> +#define FS_XFLAG_COMPR         0x00200000      /* Compress file */
> +#define FS_XFLAG_ENCRYPT       0x00400000      /* Encrypted file */
>
>  #define FS_XFLAG_HASATTR       0x80000000      /* no DIFLAG for this   *=
/
>
> --
> 2.56.1.dirty
>
