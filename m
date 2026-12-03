Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796313576;
	b=XV8wes5eQn9rWq7bUksiIbKnbllPIT5GeP8DU1k8Up6Q/206nr5Gdc5VyFhcJk+H+niG
	 6IU+/BEywl7g8r7yD5d5buBByG4pYwsmYOnfcuxwyqLOK5UlWwW5oRvvx61Ef5zlh8tzP
	 nQpbonCM47YdGivQ7nsTUsvqKA/S04ZJI8zwDCWjrxcoLcm6TOGPwjOdWD/2GOUKKt0Cl
	 sC0bJHQjrlMpv1PRAymFy5IKlDSZzuYysh5JKcUaK7kCK1WyBLwQjbIO80XoeFSj9oifr
	 FGes4vg/iKkC3WHI5YQLmZ1pZNhts+n+huYKOf3rAFf7jBcJ4ZfVx0k4FbTx7GlyvUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XymPZlwqhZwEDN4MByRMPFzR4W7NqRsep1/NmZNQgBQ=;
	b=3e4VN6oZXtvZ+sFdaR7z9AKVhfI5pwliRx67L0DiNkchTTp8ZNueoqWfJy2LzxSpfrh8
	 AXujr2G/7u7snZJdPeMRoS868dc1a3iVUwcaE3kJBU70LrYMacJtIlGDlO2tTVAt2v4qR
	 gygcaC8MRY2i+xVPwis44NVvvn4xJfc7SycxtedZ0N1FWEQcAnQCFpMNBzGrlWIknYLHi
	 CMKHMKcOnqoQQiR70I5PmzYMUpN5PrvKEGycdTMZy/LhvKSA7FrxuHibIKbXTRhVqOnao
	 rv6WAGLBy71xRcK55Bd2xwV1NW738DXwu42sbKG1bfcoeVNcLNJy7DSxiEuI4/jzOKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rSA7cnN0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59CDE606A691
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 15:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59CDE606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rSA7cnN0
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c50e26763a4so2435466b.1
        for <ntfs@lists.linux.dev>; Thu, 03 Dec 2026 07:59:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796313575; cv=none;
        d=google.com; s=arc-20260327;
        b=XpDrtbSlSbzLQK50Zy+fMIlxPNfl7hauv7sSgueiswtyL0ui9v2MLJK60UlClTCcrp
         3W5nws6VD2zhAbyONDvnkeacY+irYoNPU/PXlDK5nmEy0TT0IunMg8FTijnqXIR0pn2b
         CRT8GrBflrBkHDeqPpckgIsRJUuCvcl5GS7476Y+joSCzAJ0WVRo+sUorcwgCOrJ3ZUL
         Z24nofYd9oXMdl1W3WeliA7mJDuOUAhD5h3yIIcrkomtLYdlrQgC13Wg4+pLxxhUEXnt
         MNhf+VEFiJk5l46Fcz9HU/6ojjgktLdiXoe9sGgawEnjG2z89+99EFRCEarwtZBS6wd5
         7Faw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XymPZlwqhZwEDN4MByRMPFzR4W7NqRsep1/NmZNQgBQ=;
        fh=b0cCgpOgvD+Ey8G447LCbrix1uBSGhCqKDEYqIKI0Pg=;
        b=SfwwmtbRbNw7hXPYucJI5izt6MIg1ByC9MtPGp382aDkQs9xs4FQ4sAvKWKOH6U3Cb
         opfHb7DW17WOtROzAWi6V8oe1SrvOQtCGEScyUEK3l4/75fx1+1RQlSlxFyfd4hGqVrt
         5WNUrGuWsZLf4wc/aMyMBNKpyKBRcbMFdYkhUZvPyt454VtpKU+G8Aigm21IqoZ6KeHr
         LPUWBeaMwMNc6dwtlxiLF8OyAMMttDL57bD+RdD+oPnzIpbKtiCsLYxqUPRiBcumNWRH
         oFSFMVTVH7nIlNtonzPsT2ghnkfkz5pQpoYksQZkCVrWuy9FmUzDPwamuDWqHkultmuq
         u+Yw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796313575; x=1796918375; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XymPZlwqhZwEDN4MByRMPFzR4W7NqRsep1/NmZNQgBQ=;
        b=rSA7cnN0VC+XxqvnSdnWEJ0bvjLGcJVNnPtQ5qLy8JTSVfaalvcSStoEF/KToxhKvL
         H3aKwSTHLOEe12FOytkUxEWygfTDiXKn7ZOtBpIig54wLfXVdOkQA+H7qLTPq+/YzbYW
         WlY9hv26di+wDYUwQtKe9vhhMA2zVdsVUPeSM5mlvLJo/Lp9mOpIgB40LeQNUU0YowMZ
         03xMzK7tNaszfQOybMNIxmOeKn2BEsKQgRdX8B/MjbsudpxT/OIoWwUO43RvH8mM/ZvT
         SVsuN2GTV2IiwmLfptnYbyUxU3sm3bEFXMJd/dV9Wh2ftHCc8TEAw2RXdIGoL/PcMw/L
         iFeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313575; x=1796918375;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XymPZlwqhZwEDN4MByRMPFzR4W7NqRsep1/NmZNQgBQ=;
        b=Gqb/x+wHdpjnWyS8NfwlQSg9jFVOXn8CjNQKa5ceush3MDWkpkxXVXx1h1XZ8eVKwg
         DUzR1j7aTSJ5JOivRE2R1e68L/OG4J9gHNte0hYUevPiam9z7TLOh8A3JOuZkfHh7My9
         89C/yBI/pjeRJxiUYzCjE6w89qLtdzK4ugy1XXa+5esqqo/vWzN4HXjzbl/iWdGGkVdz
         vV/D/D53XQYX6Et3d3mablcFmWeeBPV+32fjGYTBtEAe2OhGwYbgc3KgRqH8Jo2gGTD9
         q9Mxv6yJKFmzEwGCPrGt2kK838TOpRqrYbBbKlfbufhiqfNOlJogCrUZRU63IJ+QMkdA
         MXlg==
X-Forwarded-Encrypted: i=1; AL+hErE0n+R7MB5P2ZFk8bmX1g8nqACLLowNbpwao1USwIHthm07YPgaj1Q7lwNqcrVAqVr6uRkW@lists.linux.dev
X-Gm-Message-State: APuU4Z/+5BP7P/qXkr4YnI2o1uo7v1RREHhKB5u03TxRulzDjwzfi2vk
	8l5WuSCp0YpQGnORiL579qtYkx70OortQo2r848MK8W9SAcboOKkhBJA285SWt9EoQpA/rO4ohz
	MPq5sQVfOfPMaA8Z8fU/fvLaiwSD9gaY=
X-Gm-Gg: AZFdTZfpU4NQlooDycq4K/mX0u8jrdEkJdpjENNSTr4xSQtYUMaHO5IBcQ/0qlLcjOR
	kk3lnXnZrDzR7zqXs5VrHTqJLV3Ypo8ar9+U7H4Jwdk82Kcv77RLZlO5FlRPguOqnl6BJEwa4Ku
	rSfY2wxxm9sQdVv3UFlMHNdwzTDojpj6V4eFdazMnHO/nbYZSt5UD94GJ+auYJZrTgfFQD2LQY4
	gdb0kTa6XZbdb/+EmkNv97lQuC0iuPIWIz7mKU/nuKKa6qEL1vijXL6obk51sJqc0bTJYjyz3uk
	6Hd6m69WLCYEOQMfcuuvx/Soz4LqmB1vnZN4qPUgnZ/OyeftELJgnohrOzKviWoxM8NubTkzqh7
	dnFK/WDyW3liqD26LtCSyApb0gk8s/5nYU4Rw9GO8rnCFgCKXCbbI9Iu3Z5hJeFcMatMTpQ==
X-Received: by 2002:a17:906:a099:b0:c2e:350b:7220 with SMTP id
 a640c23a62f3a-c513a99a637mr2816276966b.9.1796313574544; Thu, 03 Dec 2026
 07:59:34 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-5-koray.fra@gmail.com>
In-Reply-To: <20261202215427.798262-5-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 16:59:23 +0100
X-Gm-Features: Aa3M54rFhYPTNl5dUXcJuvF5kiXBk057U0n_xXrge0mxmYPmA0lwYxkoji4PlDM
Message-ID: <CAOQ4uxghYbaZpS8_BA-8SvkNVY=wYsxTPDP3LsYCvieH_w5nBg@mail.gmail.com>
Subject: Re: [PATCH v4 4/7] fs: advertise COMPR/ENCRYPT xflags in file_getattr()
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

On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT and update
> fileattr_fill_*() helpers so file_getattr() and FS_IOC_FSGETXATTR
> advertise them too, in preparation for upgrading fs/ntfs to the masks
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
> Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com=
/ [1]
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c           |  8 ++++++++
>  include/linux/fileattr.h | 18 +++++++++++++-----
>  include/uapi/linux/fs.h  |  2 ++
>  3 files changed, 23 insertions(+), 5 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 3b3e84226f71..5e8979e2bb44 100644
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
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 4db19556981a..898511c04f3f 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -8,21 +8,29 @@
>  #define FILE_ATTR_SIZE_VER1 40
>  #define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER1
>
> -/* Flags shared betwen flags/xflags */
> +/*
> + * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either=
 UAPI
> + * flavor. They must NOT include flags that are read-write via one API f=
lavor
> + * and read-only in another (e.g. CASEFOLD, COMPR).
> + */

This comment ...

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
> -/* Read-only inode flags */
> +/*
> + * Read-only xflags via FS_IOC_FS[GS]ETXATTR and file_[gs]etattr().
> + * The respective flags may still be read-write via FS_IOC_SETFLAGS.
> + */

... and this one are very nice explanatory comments

THIS patch does not change their meaning it only follows it
for adding the respective flags.

Would you consider adding those comments in patch 2 which
changes the macro names and adds an explanatory comment to
FS_XFLAGS_MASK?

In either case, feel free to add

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
Amir.
