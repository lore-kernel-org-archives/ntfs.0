Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797089982;
	b=Ig2wJMyGN/rmTJeNkQmZFfX65m9IavZFd//nROAFr/1MPQAfTdzPAJkfwIMiBffmIn11
	 L552QqOitpNutLK+c5I74S5PMHroKxM20/VgGr1L9yfVlAkZ7aRNSJIM3t0UJ3shox20E
	 9rX9zVYNWSmMa5MsS7XeZx6WJbih3q0RE/bcYq2QuniHdb87vhDBG+xpZDIPOTe08E1CU
	 O++fmBBbYXKnUjpyaX5tV5bij5d2mfJvWaBxQcIfL4Tz9gAGMEhZLM36aDPfo2bDvp2/N
	 f5HIh5pvX/kG3v26aElWkqXcP124ioiHUYxm8teYz7HxEV+tEzGUkcX23F8Ba/KcFlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YeDAUPnKMpZsoOIkj9HAhIKQRBh0NuGvGCyFgnf8y5k=;
	b=EOrmfTDRIcPRjGq5m6gPkoHv30L3eHftgHQr6y89luqQXnErJbSu0GNCLV/kc+9TdgJC
	 6kZMNy8rcoX9yJJtM/irmRBLTDdRnQpBQjrIYQYFfvjSDdzlH5TZeiLlVv0j3EQN/F+Nl
	 DL/NZnfcd9hrgFmdVETyUgbTjVmD+EsGDQS9MdKssiOAd1WYWmCSdS+7f06zDzNFds+CN
	 /Xcfqm7MP+/OKqAxi/xxGn5ToPjiNDPbvcZZ1XIwc61Nd1GNVO/U1xViuDCWJVoJL9pmj
	 iInCMNCPEFAhaKc1rkCvdo2LRIXJeHTtwFR3FUMCRvBVFfIqDWu0SvOGhFPCWpiQJzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QQFNxtB0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD30C606A31D
	for <ntfs@lists.linux.dev>; Sat, 12 Dec 2026 15:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD30C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QQFNxtB0
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso2130228a12.3
        for <ntfs@lists.linux.dev>; Sat, 12 Dec 2026 07:39:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797089980; cv=none;
        d=google.com; s=arc-20260327;
        b=hkdpA7doJgIBTtgmIeQFMl4dFaxywwyi8YMdRnl6m/xLFRpEv0RZbWmqbLay2hs9Vb
         JXn4JQ20Rvq1aUE5mYBBihSIqZ8GkC+uJLjecMVkNccY0Q7QeToAqlttvm6VEsGXKnr8
         e6tF9qI/OIhqJ5kLIfUINa4X2ODdlB8T+2JyTMimOqWC8Q51Nd2LUXGliIpvgGQlHZov
         RoT93uoWVsbkjKDx6RuAEiN75zYf/tirYf/ifmr8FWZwZfQbVa6aXar+ctjA5jVY6ZHa
         5MP6TCDo4qpKF7kxFecXoo68ED4kRLBAxi50Svp+zK84R5agkGc/RJ27O3UBbvidWSiG
         /6mw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YeDAUPnKMpZsoOIkj9HAhIKQRBh0NuGvGCyFgnf8y5k=;
        fh=9en0afDPAfwHsBQ8Uh+q0jcNQ9OnOji+sb37UFr31Kg=;
        b=TQEejL1F9EGX1zU1/748xU6pwVgzbnLX0kAHz4mQ+jCx4foBNHpElSf7Tqeao1ULsu
         ZGsOyr7iQGaCghL1TRjh/AH2OEcJ/XOs5GbnV6ltvPFCW6fx2+n3+j3UQMy8eSjn+baQ
         4VuCsXyddm9reymMdXiMnQMOXH+Gy+nDlEhUv5akde2fP/Vuvoy7XYcYzj5WAAApCI94
         5i2Uu+td8c7K+BHhKhHSerCbLvt6IgX2LfxYlRN3ukuu7BZE8f0KhnLG4AajE2mW6uLg
         y/e2kkkwj56jKsQCdX/50RS10AB4N8K7o4fwIdFM/DkRFtGPmXGpNqs2nZ+OY0PqSZKr
         Pkbw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797089980; x=1797694780; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YeDAUPnKMpZsoOIkj9HAhIKQRBh0NuGvGCyFgnf8y5k=;
        b=QQFNxtB0lGfLqVjRl0Omtt19DFlk7gFoCJI1JHTuvazxvGjEEofzm9TD0eLP2CZALU
         nXAMXaey3qh/MEDSQ8zpPOxuFrJ6zVZH3xqlhrtsYvjwqS1Ia2tWyPdq6SAqWeQDAnj0
         fsNmbhYYcudybwbM28nZNy9xLWEiNAy4ae7/3sP76N9tr65qpSTJJcc6de/RIaZ3l1P1
         NmmnfVTAiEpeY838Og2PeoEQ1nvEWBUjHkzT01szYqYYuJFFncYVxYVfhcsQAvt3Xxw0
         HszpFuKWAFV0ttFJJblI1aFimOKEqM6tQKQWhnBn3Erl7H1MPR5ZLqlhhHDJE9rmph1F
         qejA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089980; x=1797694780;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YeDAUPnKMpZsoOIkj9HAhIKQRBh0NuGvGCyFgnf8y5k=;
        b=Zua61yGWhs3QrJy2hnSj5B55ni2HTpkYtYK8RV3mvtmse8Vt8xB7fqxy8Shpr5G3p4
         Oqv8ZGcOFZMVEUY/xaGNE2WX7+ngIaEupGtbji0KYoiPfHR7JfHKzmnbLTpud/eovmPL
         H8BJRocYgp4rbBbRkXelAj9EFEq9+uY7lVA0bBB06q50cLje35FQ64xAjv7LF1+Dq5Y3
         mtQdCafll3tXrfulgHfXu0WnO1X04xofBixk4dyjZdLmdSqlYT1BInQeObUa0vQPXmz5
         MebbxUyE1aGy/1ZOmOWN2DN+vH/963c+7SR0UB54djYRaLII7F0v17k42MtX6jnt1I8R
         X3bQ==
X-Forwarded-Encrypted: i=1; AL+hErGhYrgsEjJfHaeFkT+Lyld6CAmynt2T37onPTQoJuv2HwZ3tk0qeiaFPUQW15o3SMdqLap1@lists.linux.dev
X-Gm-Message-State: AB4q+uHQ0k7bAuVZv6zWadPzd6GLNc91vLFlXafnzm9m0+GQZkES3EjH
	NaJjCNV9pABzzogLssofX3ze4KKpPE7AFg8x2DKbCqTLBIAkzDA01OgcdAdkWi2z7j4wcSD4l/7
	V3a6PpvUhNmUxI9cU0P3334YzNbYwB78=
X-Gm-Gg: AZFdTZff1F5GbxCYVDvqq1nYr3DCFw9QFPNHfdhTjivLWdhjMpmYwpgqZ+Si9R2FNGG
	/cw5KVjwWVt2eo8nDumDaZARjxZf2KNe8JwHygQRvZ0TYx35FzKX/GBmpMnSOc6OkpvnG6UGA1U
	5JcAPYs47aAQRZ/poE+uB/xsovDkMTBMYfeCTLU3nFcDdPdYyoEM9vFFlSySUa0AUNvtkFWJClK
	gWu2AMjHKFTLOA5ZuL1DrLt0vG4zj543PilU3h6t8VoSA7d8Syk8hVb+jcrrtudKquVXdYQzx2S
	fM0ead+15Yz4j3x3H+tOp3TChxehLUhsmQnETPbowU96nNDz7hM54Hsz7nTnrsNmYDVmGM+yqT7
	xH4kO7WsLNch+MhtjD0aCYZ1UNpXJsZVR02pgV43XB0hmWVDHwm3UNyhI4FnInnmc7UumWQ==
X-Received: by 2002:a05:6402:2403:b0:6c2:ff6c:9377 with SMTP id
 4fb4d7f45d1cf-6c36c194ffcmr868248a12.17.1797089979914; Sat, 12 Dec 2026
 07:39:39 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209143951.211723-1-koray.fra@gmail.com> <20261209143951.211723-10-koray.fra@gmail.com>
In-Reply-To: <20261209143951.211723-10-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 12 Dec 2026 16:39:28 +0100
X-Gm-Features: Aa3M54qjrbY4kMtXsgksW5Ri0swhuUFuHNuO9fE_0_OODls1EsENC--EpKCVesM
Message-ID: <CAOQ4uxg6H4b9AHLbQ9vRGOxS=E5hR9ciFrp1f7KJRYP4dQ82Ag@mail.gmail.com>
Subject: Re: [PATCH v8 09/12] fs: advertise COMPR/ENCRYPT xflags in file_getattr()
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Paulo Alcantara <pc@manguebit.org>, Jonathan Corbet <corbet@lwn.net>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 3:40=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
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
> Since during FS_IOC_FSSETXATTR and file_setattr() (with or without masks)
> the VFS strips FS_XFLAG_ENCRYPT and FS_ENCRYPT_FL (because they're in
> FSX_RDONLY_MASK and FS_COMMON_FL), ntfs sees this as a change on already
> encrypted files and rejects the operation. Fix this by checking for
> fa->flags_valid. (This doesn't happen with COMPR because it's preserved
> by not being in COMMON).
>
> Also add FS_XFLAG_COMPR in cifs' cifs_fileattr_get() so it is reported.
>
> Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com=
/ [1]
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
> v7 changes:
> - add FS_XFLAG_COMPR to cifs_fileattr_get();
> - correct commit message for fa->flags ntfs fix.
> - (drop RVB because of these changes)
>
> v6 changes:
> - remove ",ntfs" from title.
>
>  fs/file_attr.c           | 8 ++++++++
>  fs/ntfs/file.c           | 3 ++-
>  fs/smb/client/cifsfs.c   | 4 +++-
>  include/linux/fileattr.h | 9 +++++----
>  include/uapi/linux/fs.h  | 2 ++
>  5 files changed, 20 insertions(+), 6 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index a56363299b57..42abed47e1ec 100644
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

I included this patch in my prep series [1].
After some simplifications of the api, it becomes very simple and boring
as it should be, without any of these hacks.

Thanks,
Amir.

[1] https://github.com/amir73il/linux/commits/fileattr-fixes
