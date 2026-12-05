Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796510569;
	b=biywp7N7C51cfS6dCD7GWeA1topgwkK4794mN6/UwARkDCmmbhXu7LFOghaK4FREsRW4
	 wD+XNKcxHF7VXiR6sonms9/ymspAQ2W+50nzTIgQNXmnF2AxDO7u8c0DstPLt1DRMSsCA
	 ZN4JBL1bUfgGejnXEwRwbz68FwbGhbgAuH5+dHey2pgErABclsb95Ofo+uTFrE260gQjk
	 hXL43x2T8/LDJyUU6foRoSXUuLKujPbd0AE+6x2ychKIZS9/U4JqODPM/sNDn6NsvIQ/O
	 52UMMq6rvBtVH3jUYov++EtO08uNma5r0Z4eDnzgkFKcz37tK3sRNIkLqW7liG++hLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796510569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=Uu1QB40nnf5FodISJZ9Th2tCnwuHauF+EFwyBuoLcF4=;
	b=C9e7PP9/vsLERllwOt+OoBIw9c+YUTBR10t0iNckRji6poN8EUT0VQuILalCovIF0I3I
	 rtfKeKd+Y700HzLo8KvCEQRPpWAd/Y9FUnpfiejrg684PytKTkzoj5VLBg4+RiRxf8Kmk
	 PX9DlHeYc2UyYbM9qMyGxouwXSYWA3X6z98G7DMX0k/N7BQk8s161ftEUejnRk7KptOjV
	 MqYRWMIuX5k5lFhAZpPHH0uCeCXJNV5eVCWzXzq9+rm4LEYweOjnPwCAucaix0L8DG3Gq
	 GM+pUGhl8KYJ3Ce7czn1cUOWCE8spNai1sbYSQWn7oILqT33Ih7A+XVM+s0qLRWc1lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uY2nHnsg;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 966B3606A332
	for <ntfs@lists.linux.dev>; Sat,  5 Dec 2026 22:42:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 966B3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uY2nHnsg
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a32576da88so1214524f8f.3
        for <ntfs@lists.linux.dev>; Sat, 05 Dec 2026 14:42:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796510567; x=1797115367; darn=lists.linux.dev;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Uu1QB40nnf5FodISJZ9Th2tCnwuHauF+EFwyBuoLcF4=;
        b=uY2nHnsgsb97a+zU9mg0z9kfd/c4wQVg85f84e8spe5kDoqRGHffnwmV8UmN+kG3HT
         H8Pjomx9YVya2LHOjI3jL93e6928oC79JiAg9qJ44QS/LYQNEzAMhpWNCBhQZTK9D8JK
         nrZwTF49+xU98tYW/sYR2qz+Wk/ikM1QSIQkXBMR+0CY5HIEc5IMkyu00fPPgjm1JGMa
         aRawrYDCjboThpC9dIlm/3DBq/lSg7BFQXfKhJcujtPdrtXuDLmR5GgYGy6W3f5WlNni
         kyjMsdWpw4WqEUanw+vdOOBzBdSqWnqn6+GEGcHzqT/1ppaWR6QrVRKl0l4TbmAxwGIp
         1+Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796510567; x=1797115367;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Uu1QB40nnf5FodISJZ9Th2tCnwuHauF+EFwyBuoLcF4=;
        b=FIUHlg/qRsSWVu/2CP0CI5NR5JFpskyqenx6voauy1OoqEKlVCMssI9v4LLOk1UrO3
         WESqLNCTsZqLJiGcNZWnUZ0o0mcKKYhTsmupzTCSayRazR4ZfCVfNrTA6RT/FNMQVcA4
         JWEj8zEFU0qKMKHpWjD3yBT0OlzV1zmC2y+IwhsMxt+ygt3chXWjkmBNZMbb42FFoTSw
         Ru+HHxTZNbGFQ80xIAhQgR+rgcQ84r8EuAtaJHK53zTeGb8yRqVqcjkPrz6RfI/DYa9j
         iT896SSoTxk8pKQh0FLdf80Q6XFDZEZe+sRDo8CTtywiyRrfuOYYzWwTn1US1P7ySRkb
         7Klg==
X-Forwarded-Encrypted: i=1; AL+hErE/L0MzOO9BDEv1erD0vVj0NpxseYQhSzYpyywP6TIcsU+m2J1wSMVbQF4qVgf6JcTIfaJL@lists.linux.dev
X-Gm-Message-State: APuU4Z9OsU12afnQkf9ooMdWPvFWPa9/d3e7hznYjHDnPKE76TgSGfOx
	lLENo/Dotfw/V+UdG81obQuGZKyZE+to3UNGP8zYbzxtz/l1CPGadckS
X-Gm-Gg: AZFdTZdplO1pGIYs0MF8wj+EgT+QsbpudCVAPpNph+QPwe32MDUKkTtX5wn+nps3l39
	KOw3GOn1hBNbu+NkHeEgYItIWiSiA8Jp8q0R4wrqE5Zn0g1muYr59TZ7+GzUra28xuUlWzmLzly
	8Y9bWRE207IfXaHy2t7WIQ2lfW/wEWq3cQ2JnVj/DuKYgSlZ6uMxkaMYgOLheJQamfd07G1YVm5
	xfTSNt6fVWuown9I3Tultw2fU88r8aTzU8TwyMbHent8hWzLwEICANSIOQ+i9xywRxE3Vq4qEiv
	n1Ysec3WrgVPFPiTZWBRI3TzSxW1IZ1sagU9xiL6T//HxRNgazf3B+MPstVpQW8s1wNKORMABlR
	XKyBP5u44NPIOKryrfIEAhT8orvucsdnnCcUKyCXuZacWdQ+GyyEi0J0NOqt29IlxcOZbQv0Tca
	bkeTwvEQ9AjGkQmqp8wUEaEklw6BGFVrmcvjXI4sLtopfm0pMa1nfQIE/vqQaWm29SLkwd8lW9j
	Wteo30KQ8XFagBHKoNYlAAJT3+x4poA8iei7dnms0uKphR+zD+TBa3sgEBxLH2cO3d9OdcoKPqp
	N3vlWwp+k0reaH/GCbASGevt8w==
X-Received: by 2002:a05:600c:3b90:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bbeb8ef5d4mr116048345e9.24.1796510566953;
        Sat, 05 Dec 2026 14:42:46 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a30absm258509155e9.10.2026.12.05.14.42.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 14:42:45 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=1a670cff5ab662f8df103676fe4b7cf959ba64662216cdded32f3b8dc0fc;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sat, 05 Dec 2026 23:42:44 +0100
Message-Id: <DND5UFNAGR68.3LL0L2F89B9UY@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Eric Biggers"
 <ebiggers@kernel.org>, "Theodore Y . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim"
 <jaegeuk@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Christian Brauner" <brauner@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan Kara"
 <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J .
 Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Miklos Szeredi" <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, "Lauri Gates" <lauri.gates@gmail.com>, "Christoph
 Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v5 02/12] fs,overlayfs: rename FS_XFLAGS_MASK and
 shorten other internal macro names
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261205142411.164484-1-koray.fra@gmail.com>
 <20261205142411.164484-3-koray.fra@gmail.com>
 <CAOQ4uxgfm6kqvGvDAXx2KtV43gKMcMmyDudAcCDeW_eod9iQ=A@mail.gmail.com>
In-Reply-To: <CAOQ4uxgfm6kqvGvDAXx2KtV43gKMcMmyDudAcCDeW_eod9iQ=A@mail.gmail.com>

--1a670cff5ab662f8df103676fe4b7cf959ba64662216cdded32f3b8dc0fc
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Sat Dec 5, 2026 at 9:09 PM CET, Amir Goldstein wrote:
> On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
>>
>> Rename FS_XFLAGS_MASK to FSX_FSXATTR_MASK and make the internal xflags
>> collection macros' names shorter so the code that uses them can be
>> cleaner and more readable.
>>
>> Add an explanatory comment for FS_COMMON_FL/FSX_COMMON, FSX_RDONLY_MASK
>> and FSX_FSXATTR_MASK, so it's clearer which xflags they include.
>>
>> Also add FSX_EXTSIZE_MASK to avoid long lines caused only by OR'ing
>> FS_XFLAG_EXTSIZE and FS_XFLAG_EXTSZINHERIT.
>>
>> Don't touch the names of the actual xflags macros as those are exposed
>> to userspace so they can't be easily changed.
>>
>> Signed-off-by: koraynilay <koray.fra@gmail.com>
>> ---
>>
>> Sorry, dropped Reviewed-by: Amir Goldstein <amir73il@gmail.com> because
>> I added FSX_EXTSIZE_MASK.
>> (Wasn't sure if I could keep it or not)
>
> As long as you say what you change the re-review is easy so now
> may restore my RVB thanks.

Ok thanks.

> One comment though
>
> fs,overlayfs: rename FS_XFLAGS_MASK...
>
> lose the ",overlayfs" prefix please - it's out of context and
> a very robotic thing to do.
>
> The commit message is NOT a list of changed subsystem
>
> THIS is an fs: change. As such it can affect several filesystems
> it happens to affect only one (overlayfs)

Ah ok, yeah that makes sense.

Thanks,
koraynilay

> Thanks,
> Amir.
>
>>
>> Thanks.
>>
>>  fs/file_attr.c           | 16 ++++++++--------
>>  fs/overlayfs/copy_up.c   |  2 +-
>>  fs/overlayfs/inode.c     |  2 +-
>>  include/linux/fileattr.h | 34 +++++++++++++++++++++++-----------
>>  4 files changed, 33 insertions(+), 21 deletions(-)
>>
>> diff --git a/fs/file_attr.c b/fs/file_attr.c
>> index 0f2975c9b7bc..cc1621d3b710 100644
>> --- a/fs/file_attr.c
>> +++ b/fs/file_attr.c
>> @@ -102,7 +102,7 @@ EXPORT_SYMBOL(vfs_fileattr_get);
>>  static void fileattr_to_file_attr(const struct file_kattr *fa,
>>                                   struct file_attr *fattr)
>>  {
>> -       __u32 mask =3D FS_XFLAGS_MASK;
>> +       __u32 mask =3D FSX_FSXATTR_MASK;
>>
>>         memset(fattr, 0, sizeof(struct file_attr));
>>         fattr->fa_xflags =3D fa->fsx_xflags & mask;
>> @@ -122,7 +122,7 @@ static void fileattr_to_file_attr(const struct file_=
kattr *fa,
>>  int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __=
user *ufa)
>>  {
>>         struct fsxattr xfa;
>> -       __u32 mask =3D FS_XFLAGS_MASK;
>> +       __u32 mask =3D FSX_FSXATTR_MASK;
>>
>>         memset(&xfa, 0, sizeof(xfa));
>>         xfa.fsx_xflags =3D fa->fsx_xflags & mask;
>> @@ -141,12 +141,12 @@ EXPORT_SYMBOL(copy_fsxattr_to_user);
>>  static int file_attr_to_fileattr(const struct file_attr *fattr,
>>                                  struct file_kattr *fa)
>>  {
>> -       __u64 mask =3D FS_XFLAGS_MASK;
>> +       __u64 mask =3D FSX_FSXATTR_MASK;
>>
>>         if (fattr->fa_xflags & ~mask)
>>                 return -EINVAL;
>>
>> -       fileattr_fill_xflags(fa, fattr->fa_xflags & ~FS_XFLAG_RDONLY_MAS=
K);
>> +       fileattr_fill_xflags(fa, fattr->fa_xflags & ~FSX_RDONLY_MASK);
>>         fa->fsx_extsize =3D fattr->fa_extsize;
>>         fa->fsx_projid =3D fattr->fa_projid;
>>         fa->fsx_cowextsize =3D fattr->fa_cowextsize;
>> @@ -158,7 +158,7 @@ static int copy_fsxattr_from_user(struct file_kattr =
*fa,
>>                                   struct fsxattr __user *ufa)
>>  {
>>         struct fsxattr xfa;
>> -       __u32 mask =3D FS_XFLAGS_MASK;
>> +       __u32 mask =3D FSX_FSXATTR_MASK;
>>
>>         if (copy_from_user(&xfa, ufa, sizeof(xfa)))
>>                 return -EFAULT;
>> @@ -166,7 +166,7 @@ static int copy_fsxattr_from_user(struct file_kattr =
*fa,
>>         if (xfa.fsx_xflags & ~mask)
>>                 return -EOPNOTSUPP;
>>
>> -       fileattr_fill_xflags(fa, xfa.fsx_xflags & ~FS_XFLAG_RDONLY_MASK)=
;
>> +       fileattr_fill_xflags(fa, xfa.fsx_xflags & ~FSX_RDONLY_MASK);
>>         fa->fsx_extsize =3D xfa.fsx_extsize;
>>         fa->fsx_nextents =3D xfa.fsx_nextents;
>>         fa->fsx_projid =3D xfa.fsx_projid;
>> @@ -247,7 +247,7 @@ static int fileattr_set_prepare(struct inode *inode,
>>
>>         /* Extent size hints of zero turn off the flags. */
>>         if (fa->fsx_extsize =3D=3D 0)
>> -               fa->fsx_xflags &=3D ~(FS_XFLAG_EXTSIZE | FS_XFLAG_EXTSZI=
NHERIT);
>> +               fa->fsx_xflags &=3D ~FSX_EXTSIZE_MASK;
>>         if (fa->fsx_cowextsize =3D=3D 0)
>>                 fa->fsx_xflags &=3D ~FS_XFLAG_COWEXTSIZE;
>>
>> @@ -290,7 +290,7 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, =
struct dentry *dentry,
>>
>>         /* initialize missing bits from old_ma */
>>         if (fa->flags_valid) {
>> -               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FS_XFLAG_COMMON=
;
>> +               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FSX_COMMON;
>>                 fa->fsx_extsize =3D old_ma.fsx_extsize;
>>                 fa->fsx_nextents =3D old_ma.fsx_nextents;
>>                 fa->fsx_projid =3D old_ma.fsx_projid;
>> diff --git a/fs/overlayfs/copy_up.c b/fs/overlayfs/copy_up.c
>> index c147ad155b79..20f369863faf 100644
>> --- a/fs/overlayfs/copy_up.c
>> +++ b/fs/overlayfs/copy_up.c
>> @@ -220,7 +220,7 @@ static int ovl_copy_fileattr(struct inode *inode, co=
nst struct path *old,
>>         newfa.flags &=3D ~OVL_COPY_FS_FLAGS_MASK;
>>         newfa.flags |=3D (oldfa.flags & OVL_COPY_FS_FLAGS_MASK);
>>
>> -       BUILD_BUG_ON(OVL_COPY_FSX_FLAGS_MASK & ~FS_XFLAG_COMMON);
>> +       BUILD_BUG_ON(OVL_COPY_FSX_FLAGS_MASK & ~FSX_COMMON);
>>         newfa.fsx_xflags &=3D ~OVL_COPY_FSX_FLAGS_MASK;
>>         newfa.fsx_xflags |=3D (oldfa.fsx_xflags & OVL_COPY_FSX_FLAGS_MAS=
K);
>>
>> diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
>> index f1c6df39d0ae..92df4f5c071e 100644
>> --- a/fs/overlayfs/inode.c
>> +++ b/fs/overlayfs/inode.c
>> @@ -709,7 +709,7 @@ int ovl_fileattr_set(const struct mnt_idmap *idmap,
>>  static void ovl_fileattr_prot_flags(struct inode *inode, struct file_ka=
ttr *fa)
>>  {
>>         BUILD_BUG_ON(OVL_PROT_FS_FLAGS_MASK & ~FS_COMMON_FL);
>> -       BUILD_BUG_ON(OVL_PROT_FSX_FLAGS_MASK & ~FS_XFLAG_COMMON);
>> +       BUILD_BUG_ON(OVL_PROT_FSX_FLAGS_MASK & ~FSX_COMMON);
>>
>>         if (inode->i_flags & S_APPEND) {
>>                 fa->flags |=3D FS_APPEND_FL;
>> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
>> index 09e32b84e02a..79371aa93a61 100644
>> --- a/include/linux/fileattr.h
>> +++ b/include/linux/fileattr.h
>> @@ -3,37 +3,49 @@
>>  #ifndef _LINUX_FILEATTR_H
>>  #define _LINUX_FILEATTR_H
>>
>> -/* Flags shared betwen flags/xflags */
>> +/*
>> + * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via eithe=
r UAPI
>> + * flavor. They must NOT include flags that are read-write via one API =
flavor
>> + * and read-only in another (e.g. CASEFOLD).
>> + */
>>  #define FS_COMMON_FL \
>>         (FS_SYNC_FL | FS_IMMUTABLE_FL | FS_APPEND_FL | \
>>          FS_NODUMP_FL | FS_NOATIME_FL | FS_DAX_FL | \
>>          FS_PROJINHERIT_FL | FS_VERITY_FL)
>>
>> -#define FS_XFLAG_COMMON \
>> +#define FSX_COMMON \
>>         (FS_XFLAG_SYNC | FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
>>          FS_XFLAG_NODUMP | FS_XFLAG_NOATIME | FS_XFLAG_DAX | \
>>          FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY)
>>
>> -/* Read-only inode flags */
>> -#define FS_XFLAG_RDONLY_MASK \
>> +/*
>> + * Read-only xflags via FS_IOC_FS[GS]ETXATTR and file_[gs]etattr().
>> + * The respective flags may still be read-write via FS_IOC_SETFLAGS.
>> + */
>> +#define FSX_RDONLY_MASK \
>>         (FS_XFLAG_PREALLOC | FS_XFLAG_HASATTR | FS_XFLAG_VERITY | \
>>          FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING)
>>
>>  /* Flags to indicate valid value of fsx_ fields */
>> -#define FS_XFLAG_VALUES_MASK \
>> +#define FSX_VALUES_MASK \
>>         (FS_XFLAG_EXTSIZE | FS_XFLAG_COWEXTSIZE)
>>
>>  /* Flags for directories */
>> -#define FS_XFLAG_DIRONLY_MASK \
>> +#define FSX_DIRONLY_MASK \
>>         (FS_XFLAG_RTINHERIT | FS_XFLAG_NOSYMLINKS | FS_XFLAG_EXTSZINHERI=
T)
>>
>>  /* Misc settable flags */
>> -#define FS_XFLAG_MISC_MASK \
>> +#define FSX_MISC_MASK \
>>         (FS_XFLAG_REALTIME | FS_XFLAG_NODEFRAG | FS_XFLAG_FILESTREAM)
>>
>> -#define FS_XFLAGS_MASK \
>> -       (FS_XFLAG_COMMON | FS_XFLAG_RDONLY_MASK | FS_XFLAG_VALUES_MASK |=
 \
>> -        FS_XFLAG_DIRONLY_MASK | FS_XFLAG_MISC_MASK)
>> +/* Flags for fa/fsx_extsize value fields */
>> +#define FSX_EXTSIZE_MASK \
>> +       (FS_XFLAG_EXTSIZE | FS_XFLAG_EXTSZINHERIT)
>> +
>> +/* Flags supported by FS_IOC_FS[GS]ETXATTR and file_[gs]etattr() */
>> +#define FSX_FSXATTR_MASK \
>> +       (FSX_COMMON | FSX_RDONLY_MASK | FSX_VALUES_MASK | \
>> +        FSX_DIRONLY_MASK | FSX_MISC_MASK)
>>
>>  /*
>>   * Merged interface for miscellaneous file attributes.  'flags' origina=
tes from
>> @@ -69,7 +81,7 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 fl=
ags);
>>  static inline bool fileattr_has_fsx(const struct file_kattr *fa)
>>  {
>>         return fa->fsx_valid &&
>> -               ((fa->fsx_xflags & ~FS_XFLAG_COMMON) || fa->fsx_extsize =
!=3D 0 ||
>> +               ((fa->fsx_xflags & ~FSX_COMMON) || fa->fsx_extsize !=3D =
0 ||
>>                  fa->fsx_projid !=3D 0 || fa->fsx_cowextsize !=3D 0);
>>  }
>>
>> --
>> 2.56.1.dirty
>>



--1a670cff5ab662f8df103676fe4b7cf959ba64662216cdded32f3b8dc0fc
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxSTZAAKCRDmj22qf5IG
XN+zAP93jMrLIxqGOmWSeeyl3cHviYFzPDFs57JIYhDdnC8AdAEAooCGBcfsMzD4
TujymZ2hNoQ+qJXw4HYKmxlo5nyNkgQ=
=Q63G
-----END PGP SIGNATURE-----

--1a670cff5ab662f8df103676fe4b7cf959ba64662216cdded32f3b8dc0fc--
