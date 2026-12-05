Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796508926;
	b=v7mEBYhoMRgcdgJLCQg7RxZmxrXZaIsQsS+vj9r+z0Noaaxe3d7xctViYJCaCI+jNuJ0
	 Hz+xQ29YUSHCgL3wspfk4yH61srSV3IGbpdZ9g2SBOnwARq4Hon1vCvIbnEPc0V0oQOCY
	 Cfh0rKkAWx7xONYxL+8FpatPwqsSlSOAlmcE7b8ibn/z4W9/JZJRSLlW0R/KNy1Fb+rWe
	 j+zsTGKzgxi5zTbKrWgYJdZ9d35IUx3zXvS1D0AId2MGQJQE5b2v6Hk6Brr+mwbD8oo5D
	 sORIa5NZxXnj50SWc2mD1RJjKpp/JyIbZQBM4j9B+vOtC7+ryUbW6sdVxitsw19uKog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=58+RPrbz0WbidIPhVoqY0ImXNnyW+CLoEx6TxifBC8M=;
	b=V0v0LXkhtqb+inhcWF8C/9MpCgrv6/hdUPENPKPCej//IZVifreRoBoj4+YbCsDHpCFW
	 W6YdT2dfzIKm+Rd0AY1xEhIbEPHwv9Kx2krn6Edqo+6DjSc1UCW8xio7SkANG2puKqsSm
	 /nTnkHFNusQsZbbl+rBZmHXSwVYjL9IFwYGT/8ZngR5b6DgiP5sNqzTkD+4a3g4bR7SPz
	 Qp6ry9KfWN47J5gx9Aw7KnJDfv7dPKeOo1U7AMmbII3Tw8mRpNbxC03sbpj0/Ts9s2Vkr
	 F+ipjz+VHAsd87iAZQq4VC7PVs2Z9gALuw/RhqHiT4Ei5PDXWdExrotUBrUX7pbvlWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hijpyVSD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A18E606A337
	for <ntfs@lists.linux.dev>; Sat,  5 Dec 2026 22:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A18E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hijpyVSD
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so3005214a12.1
        for <ntfs@lists.linux.dev>; Sat, 05 Dec 2026 14:15:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796508923; cv=none;
        d=google.com; s=arc-20260327;
        b=mgKhSc3QmbmmP7blsl8uP3JIIBBojnkJ2kgRAIsWMzJedztbCNQ0Kbrcf3B8+NKkHm
         ZQ7WHazKPXkZxi+VI5bBDMijtnNEMpyg6QXkW6skrl9Oj9oqtRdmjaPu9Pj4k2QI6+Nf
         +8w7obO19vFghmCJLkRJyeyOW+C4ua8/AgrIH3EL147q6nrXcplAimh+FYq+ZizmeiLP
         n0P4IQAz5ZEF/AgYFl7dqpmxIY99GzftRb8BlamCJtWsngAwjGz03OyrK8KfhMOKEw+7
         4usSX8qq20C6zPX6AZ5eJzPhSrbRGgtFyfaavIoblsIvjS7mGEjFsJ4PdYeSbL+NfDA3
         bl2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=58+RPrbz0WbidIPhVoqY0ImXNnyW+CLoEx6TxifBC8M=;
        fh=UMpRhT3aXVicRYy+UNL72evIZqrQhNFVlqMCdiCBibc=;
        b=pvUxzLS5uFRW/nk/0EYT+tSb07uvUmcJ8DzGicm2QJbwQkDKtmmwqB69Js5/gDBEJX
         1yC9+VdPwYkUt5qjzbMg9er1lDyd8lfq+hG/D0ck5k8Ui3oZHSRyGo2YP/26WDOjLgxf
         05Q0upTZSbd6Mx/YJgEOFPunzWKJs+QqSL7btAcjNtr6irdo+lDf1JVqAlyiQzkFNTKo
         m/vgSv0fWNe481jzKNNGeq5GCXm3QS+HtTGJGXzD8WSafLT4lvblhGrdoB8bKsnZm41+
         ryoB7x/oNfCsGqh2IX0lqSegZBlEwC0hBZXXMZj1pjJ0bk11LEn/51hr/k+Qo+UhEzNj
         DeSw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796508923; x=1797113723; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=58+RPrbz0WbidIPhVoqY0ImXNnyW+CLoEx6TxifBC8M=;
        b=hijpyVSDoqoKvfw39P6EF1w5/pWtRrCzNOOmDWcoc6BWEhCB5RkyP9D3Lk7Sag2hZy
         1HXdPa0ssH4sUjDdE+HyO49Gcdgj7iYTye6qiZYC/kq2lXYokU3b1UxnYGjb4b/4QW2B
         VZYMfk6dpFCpIR/fwTfqJzEozfIMcYjzNMUGnJQKUEfax56SGpb2lElITsk086imUC6f
         3mcNoeORe17G9QWFZ3Br1YTJpIrZovkPNijVYcqa2ZxiQv1TSBXYAnlJcK1ydaUvJzpz
         nqEBhE8FhE35wVvvzjsrn2HN687yyxtOENijNjJOu/GU/pVPiKdvO5jeFyGF08US4RhV
         aLCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796508923; x=1797113723;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=58+RPrbz0WbidIPhVoqY0ImXNnyW+CLoEx6TxifBC8M=;
        b=D69QcI9OWppLYlhie/dakZG7HUom/3XtDQflyFsVTZljzxe+Z3jbnXQlRdT8oGepbt
         xYbYobDarhtFejcsPOQRZZ4Xgb2e+M3ZWx1jBVEZi4cEkuXVWBg7E6+29bQqPt//9h9g
         So1mWUJSodzgFf1JRwD9dP4p1K++YhveuxBQT2mxhdsepReS6tJd8YWYT05e6gzVixMJ
         B5Qv9ofbgqNVCZ4oHZLukrbdRhCTRrzSexZkm6gCzMV8YlaHud/e3Y5QYm7v8TJMrgVZ
         6S4yqetw7JalG7AabkDv1WpAwBWBVuegORwrzCtu5d6oO13G6ZOa+Faq9yBGRefG0UGh
         HCSg==
X-Forwarded-Encrypted: i=1; AL+hErFWcjNelXRamEO0ugaWNd6g+P6vBPcvHgxntBGTi8x0fY9O4BBGzoXnQ3mZDq0Z/L0hj6iV@lists.linux.dev
X-Gm-Message-State: AB4q+uGKpkY2aynfLdYn9MBSHyAk2e49qV7sMR6rmtC9Lepzs+a/Hk+0
	UnRBAX/b9h2OifE7OUHhTppv1hKROMa7N0cNftb5kTXCdne0PTJiRAyuxddUzeYFdN5XDte7Erd
	XhVK0yUu3GU6PxBMyd8fL74PxulSUmoMRfDGTd+o=
X-Gm-Gg: AZFdTZcpaCi9GGhEbumFbh1l/k/Qfm0XmvTlt3FcBbbldQyvVesnsXdYvae2tOXFtDc
	UvqmLYBdePkEc9aUDRnbKvfJNLjPtR5RGnFfuzbOiu2IPffAQS7uflVEbxiKSGwnbvxiQDr9gre
	pkeIj1ZHArpB9+FifWVQgx7QEgHx/kS7sPL2y3MhXxKGTZoENiX6lyuy55qZelbKXwXIacxs2di
	EqYPK2Und4kYH7w64hK8D89oereV73zt8Ed4YjQTyrPmPLCqFA0X/H77g94g0ZmKtHvbtK/urjq
	2MwZtyyRySloq81AKDszjGm6q5ZnwqFS+GXfMqAC6oGr71rh44EFsBNC1RuUVtPTfbeUyHx5S1c
	EXszXGs6/o8LQdxgrC0gd7HxsbQQc5a9QfWizWbiyPeYDnfkayiyKncYDlrAUFjL9MkE1Lw==
X-Received: by 2002:a05:6402:1952:b0:6bc:786e:7cfb with SMTP id
 4fb4d7f45d1cf-6bcc125e79dmr3573997a12.33.1796508923162; Sat, 05 Dec 2026
 14:15:23 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-4-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-4-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 23:15:12 +0100
X-Gm-Features: Aa3M54polua73kDQsENCUFsmLgu8k9-cM1zwNi3a8stLrEqnvxJKQ1_-UgkUgwI
Message-ID: <CAOQ4uxiuzwfhXMNFFvKL6ad43VU3pD7goY-SvntruazWEB9D3g@mail.gmail.com>
Subject: Re: [PATCH v5 03/12] fs: move fileattr sizes out of uapi and factor
 out set_preserve()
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

On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> Move FILE_ATTR_SIZE_* constants from the user-facing
> include/uapi/linux/fs.h to the internal include/linux/fileattr.h.
>
> Move old flags preservation from vfs_fileattr_set() to a dedicated
> helper in preparation for the addition of masks to the fileattr API.

This is a combination of two very random unrelated things so no.

Please move the move of flags to the definition of VER1 unless
you have a good reason otherwise.


>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c           | 26 +++++++++++++++++---------
>  include/linux/fileattr.h |  4 ++++
>  include/uapi/linux/fs.h  |  3 ---
>  3 files changed, 21 insertions(+), 12 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index cc1621d3b710..77e2f1bc22ad 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -175,6 +175,22 @@ static int copy_fsxattr_from_user(struct file_kattr =
*fa,
>         return 0;
>  }
>
> +static void fileattr_set_preserve(struct file_kattr *fa,
> +                                 const struct file_kattr *old_ma)
> +{
> +       if (fa->flags_valid) {
> +               /* FS_IOC_SETFLAGS */
> +               fa->fsx_xflags |=3D old_ma->fsx_xflags & ~FSX_COMMON;
> +               fa->fsx_extsize =3D old_ma->fsx_extsize;
> +               fa->fsx_nextents =3D old_ma->fsx_nextents;
> +               fa->fsx_projid =3D old_ma->fsx_projid;
> +               fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
> +       } else {
> +               /* FS_IOC_FSSETXATTR or file_setattr */
> +               fa->flags |=3D old_ma->flags & ~FS_COMMON_FL;
> +       }
> +}
> +


Excellent way to make the code more readable and break into
understandable pieces but this non trivial helpers needs a comment to
explain what it does, similar to the not trivial comment that you added
above FSX_COMMON.

Thanks,
Amir.

>  /*
>   * Generic function to check FS_IOC_FSSETXATTR/FS_IOC_SETFLAGS values an=
d reject
>   * any invalid configurations.
> @@ -289,15 +305,7 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, =
struct dentry *dentry,
>                 goto out;
>
>         /* initialize missing bits from old_ma */
> -       if (fa->flags_valid) {
> -               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FSX_COMMON;
> -               fa->fsx_extsize =3D old_ma.fsx_extsize;
> -               fa->fsx_nextents =3D old_ma.fsx_nextents;
> -               fa->fsx_projid =3D old_ma.fsx_projid;
> -               fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
> -       } else {
> -               fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
> -       }
> +       fileattr_set_preserve(fa, &old_ma);
>
>         err =3D fileattr_set_prepare(inode, &old_ma, fa);
>         if (err)
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 79371aa93a61..d9e89e171f3e 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -3,6 +3,10 @@
>  #ifndef _LINUX_FILEATTR_H
>  #define _LINUX_FILEATTR_H
>
> +/* Version UAPI's struct file_attr based on size */
> +#define FILE_ATTR_SIZE_VER0 24
> +#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER0
> +
>  /*
>   * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either=
 UAPI
>   * flavor. They must NOT include flags that are read-write via one API f=
lavor
> diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
> index a13c7b32a1bd..f77e2b929f6d 100644
> --- a/include/uapi/linux/fs.h
> +++ b/include/uapi/linux/fs.h
> @@ -240,9 +240,6 @@ struct file_attr {
>         __u32 fa_cowextsize;    /* CoW extsize field value (get/set) */
>  };
>
> -#define FILE_ATTR_SIZE_VER0 24
> -#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER0
> -
>  /*
>   * Flags for the fsx_xflags field
>   */
> --
> 2.56.1.dirty
>
