Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796321417;
	b=UUBkqkPmnYe1eARvOY8mLpziIeRbtR+MydyXO9UKvT99HijYxhW3IdLalVKwlOK2oVAw
	 D+6osdXFkIOz/6dHVTfakvFLYFm0WjMvcqLrOyH3aGYH0Qh525coQbyAOlFG3QFS+pYez
	 9EifIkHLpbH78tcNuI8Vy4ahX0grDUGouOsBZD+4h0OzTBM2+sRhK2aq0t83ffREau835
	 ddpr85I+ZlUWNQXUls9I9sMtzg43ka5MIm3js7U54CYCD9lGtR8ilDYnX9wSrR8dZbjfE
	 MES+nkJS5VDwP5zIU5p8Jd81+eC5Q1QUQVZkE/c/Yjsu2ibJCJUky/INV1M+e2HER5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/GYYucpcKWxflbyGceRTufP2GOxw/cVoDUtUZDJbASU=;
	b=Na35I8E2U5tCYtZJv/c7j/u9jUTFtWqHUicCSb8BqzWNRDSHUf6PZdLIpuKmX1e+1jU4
	 vrQA3bEtmjxe0Yg2iVnkjIkdGlZmA845v6zong1E1cymBY7KFkgGaRcdtJIbnjyDl0XO/
	 gGtaMlrvV0yO11OEQtfJfEvQ1i4V0dRuXSKYhNaYaRd6heI3tUoJUgnT1cvaTFEQ19sNS
	 msXIC4sp2T+dYjK68Ktz90//4GPUCV2XK9xba+7CKkHVI9iF6snrK+Ct89K+IOFNGECxz
	 oU1iWi4whAuxB7432Oizo042dTg1Zn0vWI5uheiCOWMBYyjDWgwnIbCPjxG/mEFr81A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C4VZM2Bk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D248D606A335
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 18:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D248D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C4VZM2Bk
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so75683a12.0
        for <ntfs@lists.linux.dev>; Thu, 03 Dec 2026 10:10:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796321415; cv=none;
        d=google.com; s=arc-20260327;
        b=d8CibNEQhW4y5m2YUoKeF1noQ5r9bpYwrlGcXnZjhLrsYpK//Drb2kOnrT4p3SI9Lq
         R69S2/hZO3MMMrelcDEH+jL5uDTypJFjIoIn3ScxtioDa38jiKE1hnCjWYC3DOsCSnTq
         qNqgsDj0BvSwUeMmlNMV9IMPM3ojn3vy0+ViwAcBtpPVitfJQWUMV3lQoLXNNkHfoP+U
         pKa1I1fS0Jijx+Y8XWSf0XuW1lrI03jQtOMMwrGmR3X/L+X8i3R82oIAn03ENkqmgd1a
         DvtZ/+3IpcJlivkoTI6dF+duaiZ5eCrF61Cj6FflIm0YQoVBOwbhHvnC8t6YQOayKB+a
         4R9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/GYYucpcKWxflbyGceRTufP2GOxw/cVoDUtUZDJbASU=;
        fh=uLFX/U2bNgr9c3i1ZD91WqM/UW5R6g5ruyveCvTd5Rc=;
        b=ljClqyEmNDKNJ6LKD5oKwtAa+slzEii6aINXQwe811qFjxrD2jI5IrHF79TLoFyb/7
         wp9ark93hSlc0esrB70zjJ/3kTbpj2AtGFe9Tgvoowto41BFjpgpDD/2O9rSVTRoh6xF
         m78SJzIaPqqxVqwe3Qj/oXV29awQXRE6uf/EpwLi80Hs9Z/YcdHJj1HmEnUqth7mNtc/
         0+pqJPQhyuMmKzWD5v2DzzAWGHSGTplJieJ1++t+fQJr73/dOREggv+TvmJf2dHs0Zlm
         MUqBfQFklkv2pMwmuNcMyJmfLgASPN5IMg98IESej5gSM+zHUEcGSVDfFv5CBDl6NDy7
         4Aqw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796321415; x=1796926215; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/GYYucpcKWxflbyGceRTufP2GOxw/cVoDUtUZDJbASU=;
        b=C4VZM2BkVe7F74ykw23w8zLCjtLkoW0nkhwX42l/dtaGM7Gbc/xEGVL4jlZk51VFJ4
         FC+eIwHR69wA4VjdaE+I4FbjNyyf3Lq53SQcffgy8+J0aqqyzE/+NyFoB72uDtjrXRCX
         HvChF3Pr/Sb9bdAm7zoBZXq3NK6qES1S5W5m8ER/zmGQa6x8TVnIY9Onq9h6FzAfYvFS
         zVjSdcmicKPf2R9iTnlIqxygiEo5SfXGqsaQ6eghHfu00ubcuxNzyPJ+YZ2EhHYzotC0
         hzB3ynkKaCNiX4yx1SjNyR6EyHXZivsrxXyHuky9o3AAhKQXNr+pAKBPZuMLJDScB2u8
         pH7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796321415; x=1796926215;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/GYYucpcKWxflbyGceRTufP2GOxw/cVoDUtUZDJbASU=;
        b=YKFBfOjAzZOw5ob2NpT6L5YTLBQngCOcnae0uUQBnTLpt40nBkRKPqqUs2s62NZx+E
         qwSZIqncBf4AY1scwEq2A0AXxV8tSY25DXfap3hBn2YEjUsZ2Qzoy6td6aFEdYTJrqdF
         1SvHqlb5j9fKbWGvaJGeD9vCej0clPZ0J1DoFw0coW0Ieery36RGIk4ITFt6RXItuu+b
         GtDOgTMB+RpA2GIG7/2oybr8EHhR8z/lxwhmtTH9d7iSB3zG7EsPuvnLn2jltxj49DWC
         GZku36V6NNGWT0Zu76SOvi3xjiBk+ZuW9FdQWSlOilpVeXgu4Mg+PSKr5cdES1+9Gwxl
         cnxw==
X-Forwarded-Encrypted: i=1; AL+hErGW0+rzg+qjjpoCXxVoPyJTRQNTE4IRWa7JoRc+G/+Q2oEdu5NqBXCTjo7WpTowoowe78XM@lists.linux.dev
X-Gm-Message-State: APuU4Z9RjlJCmAtFpct3zPWWcXfTyDvLYOZij/5EitOB5Vxf2t5wgkeX
	0rhlYKRkfIphRe3vBS9gueMNxBDYRZBkNl4aR1HlVeM8lg59Pc1exutbNq0UPYdqQ+6gpvaiwNv
	lqzFwHqv4j2DzliyT8jgWAfg5oaUO4QI=
X-Gm-Gg: AZFdTZcEaf0NZCQAyAv8WIEHfB9cdhYi+h9To/i8tWfup7e9yS1owiis/KJzikKbAZp
	oW0wXMKSb/vNHiz0XSxxbpcX/wbxoROMSWDiSwO3bw25G7iwgVo+dh622Dg4wo9CXN8G+9AMu67
	E8tKwLi4t/jJXcFlXqVZdX38o9jXKYL1IvYBNXIjBSXmM69V5UCsuXvp5ZJ3raayeW4nUqf1Cwp
	rQvYS8ccKPdXV7OcKXbED5ZMC7+Dw4jDNbSoeNl4XI2X+cAtVy9quXa009JCpmwi2lb/GoAu79d
	oPmxweQG1IFiVbHrWc0Mb7V7yi1lMfGV4R0GMluWQ/IwBcUuvBT8Xje83oJ0R/YwGM2btOeSAU3
	LGLcBfdzMMItb70iC/yb61bg0DwmZRBHetPTR5E96Cn9RSY8d4bwbq9Pav40QutIA5kqIxQ==
X-Received: by 2002:a05:6402:4028:b0:6bb:791:ff67 with SMTP id
 4fb4d7f45d1cf-6bb079203damr23500040a12.5.1796321415012; Thu, 03 Dec 2026
 10:10:15 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com>
In-Reply-To: <20261202215427.798262-1-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 19:10:03 +0100
X-Gm-Features: Aa3M54ozDn8vu2sXnJS7W6n20Qa7H0eQO_K_34X8igxOncSWvpJqSEHvkF-YoRM
Message-ID: <CAOQ4uxgdMOCuFKBjGv0_6CKwgjTmPpcrhTwBo0=OBMPVA6Gzmg@mail.gmail.com>
Subject: Re: [PATCH v4 0/7] Add f*_xflags_{rw,ro}_mask flags to the fileattr API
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
> This is a follow up patch series stemmed from [1] and [2], splitting the
> _mask change for the fileattr API into its own separate patch series.
>
> The series extends the fileattr API with xflags masks by introducing:
> - fa_xflags_{rw,ro}_mask fields to struct file_attr
> - fsx_xflags_{rw,ro}_mask fields and has_masks / use_masks / get_only_mas=
ks
>   selectors to struct file_kattr
> - AT_FILEATTR_MASKS at_flag for file_[gs]etattr()
>
> These masks have the following semantics:
> - rw_mask:
>   * for filesystems: advertise which xflags they support changing
>   * for userspace: specify which xflags it wants to modify
> - ro_mask:
>   * for filesystems: advertise which xflags they support only reading
>   * for userspace: ignored
>
> This allows userspace to not have to do a RMW cycle when using the
> file_[gs]etattr() syscalls, avoiding possible race conditions and
> simplifying their usage.
>
> The series also introduces the missing FS_XFLAG_PROJID flag so that
> programs like chattr can leverage the new mask API. FS_XFLAG_PROJID is
> kept out of the legacy FSX_FSXATTR_MASK and defined as part of the new
> FSX_FILEATTR_MASK group of xflags that will be used moving forward for
> any new xflag (like the one proposed in [2]).
>
> In addition, FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT are added (as
> FS_COMPR_FL and FS_ENCRYPT_FL counterparts) for fs/ntfs, which is
> converted to the new mask API as an example. Old programs will also get
> these new flags, which should be fine since xflags were made to be
> expandable.
>
> Documentation/filesystems/fileattr.rst explains how this API can be used
> by both userspace and filesystems along with the various semantics (it
> doesn't go into *too much* detail though, since that would mean writing
> the code itself). The rendered page can be found at [4].
>
> The series has been tested with custom xfstests [3] (generic/816-835,
> xfs/611, xfs/673) across NTFS, ext4 (project quotas), XFS (project
> quotas and extent size hints), Btrfs, and F2FS.
> Note: these tests were written by gemini and not manually checked,
> before sending them upstream (if needed) I'll have to review/rewrite
> them manually.
>
> IMPORTANT NOTE: there are quite a few bugs with overlayfs
> (generic/832-835 above) when using a masks filesystem, I haven't
> investigated them deeply yet since I would first need to understand a
> lot more how overlayfs works, but the robot's report is in [5].
> A few of them can be fixed with the robot-proposed simple diff at [10],
> but I haven't investigated much why it works (as I also don't really
> understand well how overlayfs works yet).

You can ask me ;)

These bugs are real. ovl_fileattr_get() reports the real layer's masks
as its own, so overlayfs gets masked set requests, but ovl_set_protattr()
treats fa->flags as the full set of flags. For example, chattr +d on an
append-only file would clear the append-only flag.

This robot fix [10] is correct: overlayfs does not support masks on set.
Please post it as an overlayfs patch in this series, before converting
ntfs of course.

Thanks,
Amir.
