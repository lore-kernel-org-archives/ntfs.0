Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796506327;
	b=HSh9XP7ESUr3CZErIVmq4RFJ/v5jFzQn/UrIVkQVlosdsRxd4mEyCVH8S5DrkFx8P+tf
	 lXdPjGv+HRe1yz5gN+Zpq+LctM7URoArAm2o24lL57IKauQ4V2IMpFW5aYWyzE8MGmUPS
	 dpJl0oY9InZljSrTGFjV60Z+BPhrs/bo/+uuR+nfeI996PEFGf9P/Rhxzq6PJhktWAfHm
	 Jg1mO5RNEATCuDMK/J+j1abpkE4LvHYztiGG/BgG5Ad9Kx8KvapWt7Mst56l0KgrFJfO/
	 wLDmAj2hYNA04KyKh1GcWEUCo6Gb8uM5QYi17Ofp2vGtV82TVVc4NeCmdjVAJIAiJEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796506327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=80MpcT54bsosLgb21Ds10AZemAT7PmOPa+Y5n0ENWpc=;
	b=I8fXCves9gnsaz5PYE7Dxr3nn1F2h2OwXeAlMIm/BIXeWJ07gb1DFE2oIQaImEyCqCg/
	 xSrRrNPupFxoWwOJkBkaSmlc1l8SivZRF2cSLNiMuzsjj1hCmzwwQv+5lSh+YskXTXogU
	 1xReKBd7X2zl8t61DcMzjKLKlzsw6p54NDXjfdXtz1r5Ut32J8ijKpiXevQgH4PdBS0Cc
	 9gJemw8ocoxUvGNbpgHKwtUHi9ZF5kBwPDix7nJn0LuMh5Zv6SJgeiyp4kpdOaPYDaZ65
	 PYUo0+ZQv0PKgchjJgTs9jVLP+NVFS+Mjwj4ceiYoOEx0CyyuUKisME2nJtBc6YQ1vw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bsFhzoBw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8634F606A339
	for <ntfs@lists.linux.dev>; Sat,  5 Dec 2026 21:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8634F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bsFhzoBw
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso2633999a12.3
        for <ntfs@lists.linux.dev>; Sat, 05 Dec 2026 13:32:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796506325; cv=none;
        d=google.com; s=arc-20260327;
        b=AF9C3D1YYeMeRYOAnh44Rj9z1ZeWpuX26WSnnu2/zL+G7EwOKWwcrnfFbbLCz482fD
         kuxtebYkivT3mXYhhqWVKY9iwagStwOXOFJL7nB2GpZtc4Vch7EmywUgLIJYf4axi4ft
         BnE6+Uh69+B91rNJiCsrVQRt8hPcpxon9Bk41oVNGaT42MlzxBzeVGkQSm/iF1xlwRrD
         gFRmRrlwrIIdPicFJDUTAHZvVuhOQOMiuAdM1PjmeN1aN8JMjNq3DI+Uv6jtwyIb7mTX
         FgF1kTzs1RptD+snnZnXCWglhmK5G2jAUHtvovNJNqsTHDe6TsUs5QKnvA6oLg5yqFk/
         +YDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=80MpcT54bsosLgb21Ds10AZemAT7PmOPa+Y5n0ENWpc=;
        fh=EHKHCHP/7UmMUVCYuQQY3sU2exYby+i6fIjXpFvuYJM=;
        b=a7Rj6CpppT/RiLF8njNgaFJkh7ykRHQE7osua3PgRU0UhIaNMoIW3J+npydqppmxxu
         MoSyejFwb4GbaR8ZhmzWu6xntMW90776ScD38CfpaIMIN8tvBSRISGBfRMn+cG09cMKG
         RQX5zc8gvuVpVNFEDxBym8aZYYhlsWYvofdeEtYYBboC6KuMiS4poxgF+cQU3l36sTkC
         WGWJ4nhY1QVJmXTCeI1qp9TSZlo//SriRKApD6IHzBXhCjgniPWbIYQwjWrxPpGYZ9DQ
         1esgCWaYag2EH4bUwy0wz0BTdSrc2cPq+zL+mJzKe8JN/q4mJsx3rw1LEfborg5o5Goq
         8RNA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796506325; x=1797111125; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=80MpcT54bsosLgb21Ds10AZemAT7PmOPa+Y5n0ENWpc=;
        b=bsFhzoBwJzNpyxFCsngoHu7sFJQL5geAli62AkEkpDfO80fcpGIstV9FKJNYBWYRst
         hEMug/57hbI7EcLbU0mtRscdYOHcdF/+a4/LgUsIi4XvhiYej+wQTZslKG8NyQ//CXsB
         9KlLcDJMguorXFb8JciQLZE+m7MbYJKIzzTmkYTM7/i/yKN7ZQ30wlIMJHMW3GBrA5Ee
         epviob+9pRLNTFroHRZlt5Z7OaS3gy5Q0pBB6hjl4lwzlzBkPEZ38DkFjUpv94eFdlbx
         3NkMcF0ooB7nKVcbA+jIT/bEvD+zP3mn5/HrJvWpefoETooDVZ8PdI7kTT6vNz8TB+uS
         deyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796506325; x=1797111125;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=80MpcT54bsosLgb21Ds10AZemAT7PmOPa+Y5n0ENWpc=;
        b=t8c5tyhH6Yn6uCYcdhOO+CFBcVRYSJlf05LiJCnqAq/3GrWi3OUu3zED6Woe8HFNwH
         J+6SJqautTDg3LDrcX6v5nCA3vJv7T5X6DAZeHd9sTRZoRxICWxX6CmQVz4sAzfijQKF
         SVtiXU+5qRK2cBGjRl59XeIQEJvNqrHHCz9mndHarJs0I8qTJX+Hookpmyk8xxpaNMPi
         FDTk+bhgE5eoF9OUDyVgLXUgYO6r/MKdW7xVVCC/+8DYLjM05mywPNkR35eUWWzfkzbG
         +HOeLY/TCtCzMo6LaGIwLvH1jDUaAQ8wi30uvgsXKWlknXh6p96NcogUPFIVIPi5+Z2J
         T3bw==
X-Forwarded-Encrypted: i=1; AL+hErEVNst1RhSaoUx06tXI7gx4T14e/sG74mtBAncD02UhN8tJlwt3GjomlrjiLu3ttDY2/wQF@lists.linux.dev
X-Gm-Message-State: AB4q+uG+cFXojexc90y3qNdvx8Dt7Shr+9S9S7jqeAINRGJ0du6f8DBn
	klAibB+Zfo3UdJv+1C9dFzMArYcQtSPutMhf0Ad5wEAsLlaWh2l3L68cZ71nK4Hzwq0+elstukI
	87+MMKtce6XhV1eONOlhoy/Rhy3ZDa2Y=
X-Gm-Gg: AZFdTZdEgL7nAQ3D7/ZCJCVcKYPtdC5IBo7IeKFhSQz005hnoHrEoSPZ0sdk9D7rMyi
	otRm7aocZXfPYawML3EAp1tkaGduB4R6WW05WHuhUlWw+w61z9gxqnIcWdM5ACHZbjos1Xmi4Ot
	GwmUoHWk8I5aBodJDbEfguYZ4/kgiX4j3PAGcu2gyxiUXK81QdRE1hGimoM1hGZ7iJgAJEGXNzC
	Lkk6BIf92adkBvMgAFUollfEEFR+sSAuawcot8P27Uftxa5pEu0O7+jtRMJZrUL09SoZUjN0587
	xZ1Yl1JH6VSLG+OlKTISzaAxbOy7BwQoHtSZlO2QLBRcaV8JplgXvRxlvoqm0Yz8pnjKM/iEdNK
	d3DprjfhIJTkAfyXUj8kXd6G8ogVBQ1wrm3OHsT8BGC1wY9lBHhbg2I1xo1FlUrXbz7hNIZO4M2
	uy+EwG4aEjoUNOen0=
X-Received: by 2002:a05:6402:2488:b0:6b6:4dcd:967e with SMTP id
 4fb4d7f45d1cf-6bcc192c281mr3552454a12.20.1796506324754; Sat, 05 Dec 2026
 13:32:04 -0800 (PST)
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
 <CAOQ4uxhjfDp-dbu_BBQTqCz7jW8FLEXaGUfWnOHGai3j3_H8Pw@mail.gmail.com>
In-Reply-To: <CAOQ4uxhjfDp-dbu_BBQTqCz7jW8FLEXaGUfWnOHGai3j3_H8Pw@mail.gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 22:31:53 +0100
X-Gm-Features: Aa3M54qoJJRt8T2vGYbfmUUqylYVqMGBprPCoYYP0NjcnnSlXQfCr_PxbMVb834
Message-ID: <CAOQ4uxizqz_7VeveQ84=GFEKsP8uR_3wY+udA7L4fu1n_p6z8w@mail.gmail.com>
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

On Sat, Dec 5, 2026 at 9:25=E2=80=AFPM Amir Goldstein <amir73il@gmail.com> =
wrote:
>
> On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
> >
> > Switch ntfs_fileattr_get() and ntfs_fileattr_set() to use FS_XFLAG_*
> > xflags instead of FS_*_FL flags.
> >
> > Add macros for NTFS specific RW and RO xflags.
> >
> > Add fileattr_fsx_ok() helper to let filesystems that support xflags
> > check for unsupported xflags and value fields being passed.
> >
> > Signed-off-by: koraynilay <koray.fra@gmail.com>
>
> This is nice :)
>
> Reviewed-by: Amir Goldstein <amir73il@gmail.com>
>
> > ---
> >
> > The robot suggested the _ok suffix and it works very well IMO.
> >
> >
> >  fs/ntfs/file.c           | 48 ++++++++++++++++++++++------------------
> >  include/linux/fileattr.h | 30 +++++++++++++++++++++++++
> >  2 files changed, 56 insertions(+), 22 deletions(-)
> >
> > diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> > index 7882e256133e..68e66e7912ca 100644
> > --- a/fs/ntfs/file.c
> > +++ b/fs/ntfs/file.c
> > @@ -150,6 +150,11 @@ int ntfs_file_release(struct inode *vi, struct fil=
e *filp)
> >         return 0;
> >  }
> >
> > +#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
> > +                       FS_XFLAG_CASEFOLD)
> > +#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
> > +                       FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)
> > +
> >  /*
> >   * ntfs_fileattr_get - inode_operations::fileattr_get
> >   * @dentry: dentry to report the flags of
> > @@ -159,27 +164,27 @@ int ntfs_fileattr_get(struct dentry *dentry, stru=
ct file_kattr *fa)
> >  {
> >         struct inode *vi =3D d_inode(dentry);
> >         struct ntfs_inode *ni =3D NTFS_I(vi);
> > -       u32 flags =3D 0;
> > +       u32 xflags =3D 0;
> >
> >         if (NVolShutdown(ni->vol))
> >                 return -EIO;
> >
> >         if (NInoCompressed(ni) || NInoWofCompressed(ni))
> > -               flags |=3D FS_COMPR_FL;
> > +               xflags |=3D FS_XFLAG_COMPR;
> >         if (NInoEncrypted(ni))
> > -               flags |=3D FS_ENCRYPT_FL;
> > +               xflags |=3D FS_XFLAG_ENCRYPT;
> >         if (vi->i_flags & S_IMMUTABLE)
> > -               flags |=3D FS_IMMUTABLE_FL;
> > +               xflags |=3D FS_XFLAG_IMMUTABLE;
> >         if (vi->i_flags & S_APPEND)
> > -               flags |=3D FS_APPEND_FL;
> > +               xflags |=3D FS_XFLAG_APPEND;
> >         if (vi->i_flags & S_NOATIME)
> > -               flags |=3D FS_NOATIME_FL;
> > +               xflags |=3D FS_XFLAG_NOATIME;
> >         if (ni->linuxflags & NTFS_LINUXFLAGS_NODUMP)
> > -               flags |=3D FS_NODUMP_FL;
> > +               xflags |=3D FS_XFLAG_NODUMP;
> >         if (!NVolCaseSensitive(ni->vol))
> > -               flags |=3D FS_CASEFOLD_FL;
> > +               xflags |=3D FS_XFLAG_CASEFOLD;
> >
> > -       fileattr_fill_flags(fa, flags);
> > +       fileattr_fill_xflags(fa, xflags);
> >         return 0;
> >  }
> >
> > @@ -207,8 +212,7 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap=
, struct dentry *dentry,
> >  {
> >         struct inode *vi =3D d_inode(dentry);
> >         struct ntfs_inode *ni =3D NTFS_I(vi);
> > -       u32 allowed =3D FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL |
> > -                     FS_NOATIME_FL;
> > +       u32 allowed =3D NTFS_RW_XFLAGS;
> >         u32 readonly =3D 0;
> >         u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
> >         unsigned int new_fl =3D 0;
> > @@ -219,43 +223,43 @@ int ntfs_fileattr_set(const struct mnt_idmap *idm=
ap, struct dentry *dentry,
> >         if (err)
> >                 return err;
> >
> > -       if (fileattr_has_fsx(fa))
> > +       if (!fileattr_fsx_ok(fa, NTFS_RW_XFLAGS | NTFS_RO_XFLAGS))
> >                 return -EOPNOTSUPP;
> >
> >         /* chattr passes the unchanged read-only flags back to us too. =
*/
> >         if (NInoCompressed(ni) || NInoWofCompressed(ni))
> > -               readonly |=3D FS_COMPR_FL;
> > +               readonly |=3D FS_XFLAG_COMPR;
> >         if (NInoEncrypted(ni))
> > -               readonly |=3D FS_ENCRYPT_FL;
> > +               readonly |=3D FS_XFLAG_ENCRYPT;
> >         if (fa->flags_valid &&
> > -           ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL)))
> > +           ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_E=
NCRYPT)))
> >                 return -EOPNOTSUPP;
> >         allowed |=3D readonly;
> >
> >         /* Case folding is a read-only, mount-wide property. */
> >         if (!NVolCaseSensitive(ni->vol))
> > -               allowed |=3D FS_CASEFOLD_FL;
> > -       if (fa->flags & ~allowed)
> > +               allowed |=3D FS_XFLAG_CASEFOLD;
> > +       if (fa->fsx_xflags & ~allowed)
> >                 return -EOPNOTSUPP;
> >
> >         forced_immutable =3D ntfs_is_forced_immutable(vi);
> > -       if (!(fa->flags & FS_IMMUTABLE_FL) && forced_immutable)
> > +       if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
> >                 return -EPERM;
> >
> > -       if (fa->flags & FS_IMMUTABLE_FL) {
> > +       if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
> >                 new_fl |=3D S_IMMUTABLE;
> >                 /* Do not persist an immutable bit derived from the mou=
nt. */
> >                 if (!forced_immutable ||
> >                     (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
> >                         linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
> >         }
> > -       if (fa->flags & FS_APPEND_FL) {
> > +       if (fa->fsx_xflags & FS_XFLAG_APPEND) {
> >                 new_fl |=3D S_APPEND;
> >                 linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
> >         }
> > -       if (fa->flags & FS_NODUMP_FL)
> > +       if (fa->fsx_xflags & FS_XFLAG_NODUMP)
> >                 linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
> > -       if (fa->flags & FS_NOATIME_FL) {
> > +       if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
> >                 new_fl |=3D S_NOATIME;
> >                 linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
> >         }
> > diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> > index 4779aaf81b9f..d62b1cafea84 100644
> > --- a/include/linux/fileattr.h
> > +++ b/include/linux/fileattr.h
> > @@ -99,6 +99,36 @@ int copy_fsxattr_to_user(const struct file_kattr *fa=
, struct fsxattr __user *ufa
> >  void fileattr_fill_xflags(struct file_kattr *fa, u32 xflags);
> >  void fileattr_fill_flags(struct file_kattr *fa, u32 flags);
> >
> > +/**
> > + * fileattr_fsx_ok - check if fileattr flags and values are supported
> > + * @fa:                pointer to the input request
> > + * @supported: bitmask of supported FS_XFLAG_* xflags
> > + *
> > + * Used in ->fileattr_set() by filesystems that support setting xflags=
 but do
> > + * not support masks.
> > + *
> > + * Return: false if @fa contains xflags not present in @supported or i=
f any
> > + * value field is non-zero while its xflag is not in @supported, true
> > + * otherwise.
> > + */
> > +static inline bool fileattr_fsx_ok(const struct file_kattr *fa,
> > +                                  const u32 supported)
> > +{
> > +       if (fa->fsx_xflags & ~supported)
> > +               return false;
> > +
> > +       if (fa->fsx_extsize && !(supported & FSX_EXTSIZE_MASK))
> > +               return false;
> > +
> > +       if (fa->fsx_projid && !(supported & FS_XFLAG_PROJID))
> > +               return false;
> > +
> > +       if (fa->fsx_cowextsize && !(supported & FS_XFLAG_COWEXTSIZE))
> > +               return false;
> > +
> > +       return true;
> > +}
> > +
> >  /**
> >   * fileattr_has_fsx - check for extended flags/attributes
> >   * @fa:                fileattr pointer
> > --

One more small improvement:
Please use fileattr_fsx_ok() for fileattr_has_fsx() to get rid of it's
awkwardness:

and also add that same "used by whom" part to its Kernel doc:

* Used in ->fileattr_set() by filesystems that do not support setting xflag=
s
* which are not converted by vfs to FS_*_FL flags.

static inline bool fileattr_has_fsx(const struct file_kattr *fa)
{
        return fa->fsx_valid && !fileattr_fsx_ok(fa, FSX_COMMON);
}

Thanks,
Amir.
