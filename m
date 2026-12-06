Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796564434;
	b=qK22tYwqdC98DQzFWYVvy3uTbdXiuKrcchSM1c5+wccadbB0RaPwDDAydAkipEavqOxu
	 MKrOhieCb/MppzWtoIo5dzXKUkrP7Vhk4dkBjS7jiInJ58y8NATkegKHdqIhazpcyJ4k2
	 XPkL4J1OYYhKfnngD7upgn4vaC6EIbKFjkBEj6J+c79N2/WsMF7QjJQ4cejo3xpDBXqTx
	 gBvDeV4RUupC1kWN7lbQYgapKLG6ikT+wrXonMQHATcWWnNPvVe8Q5FDsrxsFWq3oeO8F
	 fzc2/U0vdOPG4v727rVBemfnW/smW3HU0kbByrHq58OJFjAbhKVfCvQba5QJYEashLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796564434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jqIiFYN06of2UV6bOc9XHu7fW8HostUmcsHyEcghIYs=;
	b=WGMsgpsZf8VT1R8HQjVsmllWFh3W0QMG85z4uCxPavB45IJUTsvqJDIIqtW+wQzCSQqx
	 ECwtMSATytjxrAhylYnt3T/C6Ei70HinCbwt4fxSK6ZU06ZnPRs+mM2CJVAlOfsY96zmZ
	 KXgoztYiaD6oVhOUx6i4kxdoTqUxtLDymvnMV+6lCPOCfdblxAwPivoBPA8K2igFH2OrP
	 DJazDC3DfsekqFrR7JZsh15uXVuFRQbJ7b0oup1bH4M5Urw/C/nQoLMk2j0oyd8I1ogJ6
	 io+YoHOX8t0RO9RBiLsQVzyviq41wPVbrSDz0qiz+zdCLWteavgV3WcZMB7RLIzcYIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oWEwpq7B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B69E6606A330
	for <ntfs@lists.linux.dev>; Sun,  6 Dec 2026 13:40:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B69E6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oWEwpq7B
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6ba1e22ff4dso2924820a12.2
        for <ntfs@lists.linux.dev>; Sun, 06 Dec 2026 05:40:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796564432; cv=none;
        d=google.com; s=arc-20260327;
        b=UeWynBFthGQsr9IzOHZLsqyL6UNe2FkJMw+4II22vl3A5Wwje2Bf9B56A/d7GY4Wwf
         MPsbpO0lPWYrcLKoYf4dbWDg1gMWhTsYrvvKEv/O0XZe6JLAo7TQQpF9G/trqWlz8O2o
         Ln1ub04rrA2l3cZcw/GqwDHEGUhgcMM2IYkFbb2gHC8HNPZd8h9nnsufsezythpORk2T
         EQk1pcWYyuU4V7goUQdqU85RcV1MuyB2uipHswREoRUTMklzaQkdeqZdxGftkRljdqHC
         BRoQZXPQI8KNAHYoIAbaix1hcvc8yVRrXziJCrFsk+8EpB5J3NlkkJ4Fyc929dehULm5
         sHjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jqIiFYN06of2UV6bOc9XHu7fW8HostUmcsHyEcghIYs=;
        fh=/1A4CbogFVgifkAmSvPJUJHUY9PqGWvk8ClqH7ozM4c=;
        b=e5c657JFoR8FdtYPiaKTDaUurzh2YUNojKpiQeBTF3AZu+XuBiDtEvAtk2HJz9Eb+J
         6VhE2YmK0QDWs6BZqtmUUQHfpuebk+yNqtZQJnsZY1AWkPKSDB22+BxYoX294kIdHsE0
         DMi1sCsNi3O1o5wBPbAbustNzjjc8OztMathKsmvaJxJt13+lcDpDrgSpW0QGvSqgkRd
         tlsHID5YPafnrcuS76pkNr74AVF9aNr+I/h1hhCuBxTnkJsQ2Ai2LgC0sYVzaP+fr3RC
         3okE2oV9MkhVNWBJropZ0uarmKX1jb1+Ssh9IIQleKqXp91HWBJOInLOdca8rlt2ybRQ
         6oNA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796564432; x=1797169232; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jqIiFYN06of2UV6bOc9XHu7fW8HostUmcsHyEcghIYs=;
        b=oWEwpq7BeyP316wSVCbGQX3wqZQgp8akQUMr1+Qe7sTW05F55OI8xmtzl42KekTHiT
         GdL6UWH2v08hSPmSe7fwmDi5VM9CzTZssbc96qiUSr5kb3X6wOYGe9qlZZkAJneK2mrm
         AAVid2FMZxlcH1CNvTk1GmE3J4Rl3qH8B+DaIGULrSW948Khf3MdmA/YqEgK1gGYcmHu
         qgtEXrscGXX4FUNcdoN6l8hIBrAq6YfVG3pFWAYBZ1QdT5jcSBU70yK6nrcKSMcHFPsS
         8/YV9n5XtJbm1Ghc0p78KeOKi1QvZ51XWfZZYZ6ruNX+rM8YvzZrR6XpdlQ/KqA1VWEz
         z+sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796564432; x=1797169232;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jqIiFYN06of2UV6bOc9XHu7fW8HostUmcsHyEcghIYs=;
        b=pm45Ivusw/D02BhvRxupUolDM0KlGBZjjULzAcYsKj8SdmK4W5t8N8/cHC+Lwwyirv
         rOAUI5fEUshVRWR7O7b62035sPkzc2YlHY2kLRE/6H9+Nr9PCvUMOMj8WsdGFqla87Md
         hlJeg5DAet7gsE2BphcsZiyNVK/FTc5C9FTGxDr2hDAG0a9xgYFmoMQRaUgvEoZs/Hyj
         KIWTole4r8f49GaA/iOwwi7XDf3nJJb0FbQy/aKvVmLWak7MKfXuFw5bX9CPTAlKyRJX
         CgWFH+ut4XDJ16CQXg01kn94uSRa+NW9X4Z+PEC1VQjc0BWqdH2f/1j0rZPi0H8pCHby
         68Og==
X-Forwarded-Encrypted: i=1; AL+hErHzIMfQb1f0eUmo0aH19rbCmVuKL8F8up1U9ZtwCJxdAIpcL17A5GezLX890gaZcmS1DMsF@lists.linux.dev
X-Gm-Message-State: AB4q+uH86fWaxnQkvQpHYDq8bJUnQ8x2ndM7ZBx9Aw4+xLAq3Nz8ccqB
	1ZI9uXe8HrlpMlaZ0h6p09KnzFJ3Wgxy6mTTUpHsjvEZbgl+j5DQufnItTU6dBLg/WUg7VygQ5O
	pDb9oR8UKzqBx/nfwLQClKaj9X9s7C7s=
X-Gm-Gg: AZFdTZfge+IbaLRh1i0FyWMsMY3TK9ux/lncjkJtqSAV+3/M3LVLIdmouzkgAbnN9pX
	HAV4oc4iwBq6N1Z/WQDIyZhmTWNNqKXLF1+xC0k+Cgk3km/FnQpkHasn7FTW/4vP6hav34WHQ5Y
	K7GzfJoNNI/Vi/+jOKXm0YsB16uvWD5fHSOfPXAaR8WyIiHdqLtTN9zolCJrastqJZZ3ecB1vn0
	W+JSKkMydLscU3vlB4eD86YT7pwZmeNZXRtvpdsBRKonclAnhfDmitT7qZpezxWeMWkWIwEhs7+
	/BFPcti3710hLsjdicafpiHLh1BDbkMOekGXAEY7HTomSFWf0wf/vUPceubyHwQwK12Xyv9+nXm
	bDRB5sPEanc8IxxUNWpEbUCy2mepjNy6VtJtQeWmu2OuuCJQMA3YjzTzO5SuOduvF2BpHnw==
X-Received: by 2002:a05:6402:1f8f:b0:6b5:7fe8:5275 with SMTP id
 4fb4d7f45d1cf-6bcc1d221d4mr4606244a12.38.1796564431653; Sun, 06 Dec 2026
 05:40:31 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-7-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-7-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 14:40:20 +0100
X-Gm-Features: Aa3M54ogDOtkmMr4lnfbcFNx_i-9ntLRQXyuw17fR8o56BNrH6LO6peENQbHy-Y
Message-ID: <CAOQ4uxg00KrZjvDTOiA16treyPU2cqGVERD10+fOj8TJzcgFQA@mail.gmail.com>
Subject: Re: [PATCH v5 06/12] fs: add UAPI implementation of xflags masks to
 fileattr API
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
> Add fa_xflags_rw_mask and fa_xflags_ro_mask to struct file_attr, both
> __u64 to match fa_xflags' size, and bump FILE_ATTR_SIZE_LATEST to
> FILE_ATTR_SIZE_VER1.
>
> Add FSX_FILEATTR_MASK macro to define VER1+ xflags, even though we have
> none yet, since it makes the code clearer.
>
> Add AT_FILEATTR_MASKS at_flags option that userspace needs to pass
> (with usize >=3D FILE_ATTR_SIZE_VER1) in order to be able to use masks,
> otherwise normal FS_IOC_FSSETXATTR semantics are used.
>
> Without AT_FILEATTR_MASKS:
> - on GET: set fa_xflags_rw_mask and fa_xflags_ro_mask to 0 and strip new
>   xflags added in or after VER1, so older programs doing RMW don't pass
>   them back on SET;
> - on SET: reject the operation with -EINVAL if fa_xflags_rw_mask or
>   fa_xflags_ro_mask is non-zero; if they're zero, convert the input as
>   necessary for masks filesystems or do normal RMW for non-masks
>   filesystems.
>
> With AT_FILEATTR_MASKS:
> - on GET: if the filesystem supports masks, they will be filled,
>   otherwise they will be zero, either way return the full struct;
> - on SET: convert the input as necessary for non-masks filesystems or
>   pass the input directly to the filesystem if it supports masks; if the
>   rw_mask is 0, reject it with -EINVAL; also reject with -EINVAL if a
>   value xflag is in fa_xflags_rw_mask and it's cleared in fa_xflags, but
>   the value field is non-zero.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c             | 104 ++++++++++++++++++++++++++++++-------
>  include/linux/fileattr.h   |   9 +++-
>  include/uapi/linux/fcntl.h |   6 +++
>  include/uapi/linux/fs.h    |  31 ++++++++++-
>  4 files changed, 127 insertions(+), 23 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 2cc06b5117f8..8b9785447e72 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -116,10 +116,10 @@ int vfs_fileattr_get(struct dentry *dentry, struct =
file_kattr *fa)
>                 return error;
>
>         if (fa->has_masks) {
> -               fa->fsx_xflags_rw_mask &=3D FSX_FSXATTR_MASK;
> -               fa->fsx_xflags_ro_mask &=3D FSX_FSXATTR_MASK;
> +               fa->fsx_xflags_rw_mask &=3D FSX_FILEATTR_MASK;
> +               fa->fsx_xflags_ro_mask &=3D FSX_FILEATTR_MASK;
>         }
> -       fa->fsx_xflags &=3D FSX_FSXATTR_MASK;
> +       fa->fsx_xflags &=3D FSX_FILEATTR_MASK;
>
>         return 0;
>  }
> @@ -128,10 +128,13 @@ EXPORT_SYMBOL(vfs_fileattr_get);
>  static void fileattr_to_file_attr(const struct file_kattr *fa,
>                                   struct file_attr *fattr)
>  {
> -       __u32 mask =3D FSX_FSXATTR_MASK;
> -
>         memset(fattr, 0, sizeof(struct file_attr));
> -       fattr->fa_xflags =3D fa->fsx_xflags & mask;
> +       /* Pass the masks to userspace if underlying fs uses them. */
> +       if (fa->has_masks) {
> +               fattr->fa_xflags_rw_mask =3D fa->fsx_xflags_rw_mask;
> +               fattr->fa_xflags_ro_mask =3D fa->fsx_xflags_ro_mask;
> +       }
> +       fattr->fa_xflags =3D fa->fsx_xflags;
>         fattr->fa_extsize =3D fa->fsx_extsize;
>         fattr->fa_nextents =3D fa->fsx_nextents;
>         fattr->fa_projid =3D fa->fsx_projid;
> @@ -167,15 +170,50 @@ EXPORT_SYMBOL(copy_fsxattr_to_user);
>  static int file_attr_to_fileattr(const struct file_attr *fattr,
>                                  struct file_kattr *fa)
>  {
> -       __u64 mask =3D FSX_FSXATTR_MASK;
> +       bool use_masks =3D fa->use_masks && fa->has_masks;
> +       u64 mask =3D use_masks ? FSX_FILEATTR_MASK : FSX_FSXATTR_MASK;
> +       u64 rw_user_mask =3D fattr->fa_xflags_rw_mask;
>
>         if (fattr->fa_xflags & ~mask)
>                 return -EINVAL;
>
> -       fileattr_fill_xflags(fa, fattr->fa_xflags & ~FSX_RDONLY_MASK);
> -       fa->fsx_extsize =3D fattr->fa_extsize;
> -       fa->fsx_projid =3D fattr->fa_projid;
> -       fa->fsx_cowextsize =3D fattr->fa_cowextsize;
> +       if (!use_masks) {
> +               fileattr_fill_xflags(fa, fattr->fa_xflags & ~FSX_RDONLY_M=
ASK);
> +               fa->fsx_extsize =3D fattr->fa_extsize;
> +               fa->fsx_projid =3D fattr->fa_projid;
> +               fa->fsx_cowextsize =3D fattr->fa_cowextsize;
> +               return 0;
> +       }
> +
> +       if (rw_user_mask & ~FSX_FILEATTR_MASK)
> +               return -EINVAL;
> +
> +       /*
> +        * Pass xflags clamped to the rw_mask, so the rest of the code ca=
n
> +        * assume that if a flag is not in fsx_xflags, it isn't being cha=
nged.
> +        */
> +       fileattr_fill_xflags(fa, fattr->fa_xflags & rw_user_mask);
> +       fa->fsx_xflags_rw_mask =3D rw_user_mask;
> +
> +       /*
> +        * For value attributes, clearing the xflag bit in fa_xflags whil=
e
> +        * selecting it in rw_mask requires the field value to be 0, to p=
revent
> +        * accidental resets.
> +        */
> +       if (fa->fsx_xflags & FSX_EXTSIZE_MASK)
> +               fa->fsx_extsize =3D fattr->fa_extsize;
> +       else if ((rw_user_mask & FSX_EXTSIZE_MASK) &&
> +                fattr->fa_extsize)

nit: this line break seems unneeded and break the flow
FS_XFLAG_COWEXTSIZE doesn't do it

> +               return -EINVAL;
> +       else
> +               fa->fsx_extsize =3D 0;
> +
> +       if (fa->fsx_xflags & FS_XFLAG_COWEXTSIZE)
> +               fa->fsx_cowextsize =3D fattr->fa_cowextsize;
> +       else if ((rw_user_mask & FS_XFLAG_COWEXTSIZE) && fattr->fa_cowext=
size)
> +               return -EINVAL;
> +       else
> +               fa->fsx_cowextsize =3D 0;
>
>         return 0;
>  }
> @@ -377,7 +415,7 @@ static int fileattr_set_prepare(struct inode *inode,
>                               struct file_kattr *fa)
>  {
>         u32 rw_user_mask =3D fa->has_masks ?
> -                          fa->fsx_xflags_rw_mask : FSX_FSXATTR_MASK;
> +                          fa->fsx_xflags_rw_mask : FSX_FILEATTR_MASK;
>         u32 changed =3D 0;
>         int err;
>
> @@ -593,7 +631,8 @@ SYSCALL_DEFINE5(file_getattr, int, dfd, const char __=
user *, filename,
>         BUILD_BUG_ON(sizeof(struct file_attr) < FILE_ATTR_SIZE_VER0);
>         BUILD_BUG_ON(sizeof(struct file_attr) !=3D FILE_ATTR_SIZE_LATEST)=
;
>
> -       if ((at_flags & ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH)) !=3D 0)
> +       if ((at_flags &
> +            ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH | AT_FILEATTR_MASKS)) =
!=3D 0)
>                 return -EINVAL;
>
>         if (!(at_flags & AT_SYMLINK_NOFOLLOW))
> @@ -602,7 +641,10 @@ SYSCALL_DEFINE5(file_getattr, int, dfd, const char _=
_user *, filename,
>         if (usize > PAGE_SIZE)
>                 return -E2BIG;
>
> -       if (usize < FILE_ATTR_SIZE_VER0)
> +       if (usize !=3D FILE_ATTR_SIZE_VER0 && usize < FILE_ATTR_SIZE_VER1=
)
> +               return -EINVAL;
> +
> +       if ((at_flags & AT_FILEATTR_MASKS) && usize < FILE_ATTR_SIZE_VER1=
)
>                 return -EINVAL;
>
>         CLASS(filename_maybe_null, name)(filename, at_flags);
> @@ -627,6 +669,17 @@ SYSCALL_DEFINE5(file_getattr, int, dfd, const char _=
_user *, filename,
>                 return error;
>
>         fileattr_to_file_attr(&fa, &fattr);
> +       /*
> +        * Caller doesn't know about masks, so it also doesn't know about
> +        * xflags added in or after VER1.
> +        * Zero out the masks and strip VER1+ xflags.
> +        */
> +       if (!(at_flags & AT_FILEATTR_MASKS)) {
> +               fattr.fa_xflags &=3D FSX_FSXATTR_MASK;
> +               fattr.fa_xflags_rw_mask =3D 0;
> +               fattr.fa_xflags_ro_mask =3D 0;
> +       }
> +
>         error =3D copy_struct_to_user(ufattr, usize, &fattr,
>                                     sizeof(struct file_attr), NULL);
>
> @@ -646,7 +699,8 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char __=
user *, filename,
>         BUILD_BUG_ON(sizeof(struct file_attr) < FILE_ATTR_SIZE_VER0);
>         BUILD_BUG_ON(sizeof(struct file_attr) !=3D FILE_ATTR_SIZE_LATEST)=
;
>
> -       if ((at_flags & ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH)) !=3D 0)
> +       if ((at_flags &
> +            ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH | AT_FILEATTR_MASKS)) =
!=3D 0)
>                 return -EINVAL;
>
>         if (!(at_flags & AT_SYMLINK_NOFOLLOW))
> @@ -655,7 +709,10 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char _=
_user *, filename,
>         if (usize > PAGE_SIZE)
>                 return -E2BIG;
>
> -       if (usize < FILE_ATTR_SIZE_VER0)
> +       if (usize !=3D FILE_ATTR_SIZE_VER0 && usize < FILE_ATTR_SIZE_VER1=
)
> +               return -EINVAL;
> +
> +       if ((at_flags & AT_FILEATTR_MASKS) && usize < FILE_ATTR_SIZE_VER1=
)
>                 return -EINVAL;
>
>         error =3D copy_struct_from_user(&fattr, sizeof(struct file_attr),=
 ufattr,
> @@ -663,9 +720,9 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char __=
user *, filename,
>         if (error)
>                 return error;
>
> -       error =3D file_attr_to_fileattr(&fattr, &fa);
> -       if (error)
> -               return error;
> +       if (!(at_flags & AT_FILEATTR_MASKS) &&
> +           (fattr.fa_xflags_rw_mask || fattr.fa_xflags_ro_mask))
> +               return -EINVAL;
>
>         CLASS(filename_maybe_null, name)(filename, at_flags);
>         if (!name && dfd >=3D 0) {
> @@ -682,6 +739,15 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char _=
_user *, filename,
>                         return error;
>         }
>
> +       if (at_flags & AT_FILEATTR_MASKS) {
> +               fa.has_masks =3D true;
> +               fa.use_masks =3D true;
> +       }
> +
> +       error =3D file_attr_to_fileattr(&fattr, &fa);
> +       if (error)
> +               return error;
> +

What is the reason to move this call after the path lookup?
It changes the user visible error for invalid input, e.g. invalid
fa_xflags on a non-existing path now returns ENOENT instead of EINVAL.

I see no reason to do it and it is inconsistent with the get syscall.

With those monir comments fixed you may add

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
Amir.
