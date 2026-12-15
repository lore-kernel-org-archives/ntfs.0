Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297962;
	b=G8Sg/VKrqkYLihxK74xHvWOuoRSmJq2CVQD3U6sQy89onkDDZj0GFEnQ4rHqDoToLbPr
	 F//xH8VPrEPbeNGq9KgvImFZGdU3+DdxXYWjC+2nM6rFLJ2TQxyzEu4ZtzAVm8dd3cLO6
	 m2gJ3Xp3ZI069R5g4jT0rJn+Un8c8oitXJ+aWXg+NlKi9t/OMfv3G1r8XhETqodHqQ0D8
	 Vd2VDmaDJPdf9b8Y9zMkLwizUqDtggRtk0pu9rNR1fh9DN9Ck61qCuX5QaX3hvBpWY/oh
	 F8u3j26L0jlcwdedTjOPaxe5gl2DoyM4ccohAC1XJmdpetQWtO0C5GNANOtzklEGnrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dWsd/KEU4B7FaEb8fBKhBoe/25MhZ2wctpw3wIeqxz4=;
	b=BG+So8HOQ5OFRvY4Nu3p7Mb/KKZnh7rUqwWbRcGBKnnnAVBtNz8ZMkpnFR1IoXJRvN/N
	 bMRXp8asGLs6yXCqXzUObDd3KPc1YHY/qUybD5LXzTVR+SkzJrXkqGznLAnAYi079F2Ph
	 qAJns4tw/4OlZ3PxaXqeL88gFlqOFPbUnuvjGRymu2bQspijDJNkj1x7jdEz16g0kdIi6
	 1ZQ1brcmxc44Z9H7TQ8qKjJB5QBfbv6daQRLedSfGB6RE6C4ebNoK+0zSvQ+vtieiO0aP
	 4wlm8h/k6lDHTns1Wk0dexrfVdU2FWFXUVJakH2d2RaemRxhP+bxYSF5Knj5CmEoaKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PJ+ZUkqN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14388606A322
	for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 01:26:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14388606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PJ+ZUkqN
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b708f996daso210827b3.1
        for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 17:26:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797297961; cv=none;
        d=google.com; s=arc-20260327;
        b=Z9ZBqnTJPC7p1Q9zaFXUBII5mM4KQpMgnJKzD23Ba+ME4A/JqV1XRaC83qiCoiZCSY
         yUGimuVqisrPFGC9mnW8LlseQElTt7D4WplbZc/9ygtKpiyDqpr8W68HuWmKeAWnFuZP
         HFbFOyzPPKQH+Up+t1te8HOC6o3vvahGVzm4LadaMr3gC3yHcDw8okdY/R9Zh5Lh5TIg
         1aLwKpB2VDMvPdu/Vz8uH7n8J+Zfoy/vynGMQja7JRjI9lNXsfT8uJkfaR/+yhg3K1t2
         ad/u4GFTDz5miYixeDHWYWPbwWt9O1d65tCgu3nN3IWrEiKLJmtouxdCmoh5qNyE09K+
         rZWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dWsd/KEU4B7FaEb8fBKhBoe/25MhZ2wctpw3wIeqxz4=;
        fh=iTquCvicE3RZ5qQT4k+nQDIH3ssXWVqrZegAQDbJDak=;
        b=mMPpq8hJVRZttu5fXhj9DJ064vE1xxVkV7WIlkm6nBOaMoNKdhRDk80KGmBcdJ0UMo
         VsC9lCpGi+WJMMbbnlJhXiWfdAzmsz04lcpeKGDtiE3Dj98PI4nAkUTFlQ0dx9EpOVX5
         WzoMZiLJdEM2/rwiWLwXSelBXfR55TMMbcl8wDRUnltldwaU6leSukebJOnea2Zq1ehw
         odM8YdlF7t8OSj1RozDwOD5XB/urcDgQQpqeJjz1UX7bezbsJ9EH/WPD5rA8eNaNaMvx
         rpS4t/KMWukzo2/A4+Qqjx+H624N2ibCCdT/zn5Rwq5XpZVnbBLlk99V7eee4bSGlUmP
         z9oA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797297961; x=1797902761; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dWsd/KEU4B7FaEb8fBKhBoe/25MhZ2wctpw3wIeqxz4=;
        b=PJ+ZUkqNNQ0PIbc6Qjpq/ZhHCAcnpv8SyM9Kdz90WThPZsWfevoJV+0gHZeRVbYz9R
         JXoIwM1lAvADqP+n7p3sV0BkY3dAfhi/ICVozb0E91q8EwIyb1LI9pqf08eY42ZnRhCv
         LZZd+zg6VoKLHW3bELVD3AuQZ4xipctBJurlQ0KxJBOhq3daXp+5hTdPyuV6kbS7eFEC
         A5FNGp8/C9Ou2uSWyGr/O43Jl5aJzLI4M6vJpzA7US6pCrX/5hkVme/bGwOmhLTqNp9A
         e4jiXNySUqmod8OnItf67ouBRTPbxQ52/S5TfO3d4fBi9TK5HHBGZcnL1tDYCuDsNHHF
         TWjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797297961; x=1797902761;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dWsd/KEU4B7FaEb8fBKhBoe/25MhZ2wctpw3wIeqxz4=;
        b=aZv9bmVEfW6s9a+9oCBFSOk/OreAErTCaiGI+FYxtmgHUSthBwATFbQAJChFNx5bzj
         YgiHXERvTkHWZsNDu0D/spmPk4u/PZntsEAVZ6vYkRDJ+Q+9VahTwBQTSNHh4hb9j+9R
         /fDE5sOVV08vw7d0fLukE6v9hGS7D5vnxsJXs3bDk8fP8odSs5GYh1GR8AuRnysxN+o6
         o37zIHzj2bdxgOIeC4VASU2Gqw9IdSsvNGy7MvYnldWi4dulfkA7M65rGUaTlWftJrhZ
         weGjPgn1Dxi1V+e/DQp/9rQK7tNE/JSy0mIN3giSudDkx8qhe3blZoDZmmmno01JF4RV
         aPTg==
X-Forwarded-Encrypted: i=1; AL+hErHcnBcPJiabWDkE+pwbCyjJHZPP+IucfMU6u7k7sdCZzNYUhgICjzuqCrLMdfO0rIvlgo0V@lists.linux.dev
X-Gm-Message-State: AB4q+uFS5WA7bbHIzbideK1NXRIIvxSMFMhw9FqKekxACbFCVyeQKNwh
	iRR8M5sqXuwX4AbNJ4oU5fjrbxJpT17cfmlJ9DrJogH+F0/XowgtgHusmuTqDnu3uSnWHt84ECg
	8jg0rIeGaSZf+V0nvYcSSdc7j+jKE72w=
X-Gm-Gg: AZFdTZf3jnH0oVvgDyqQGuSLMioMFP3RSjovznaOlsHtbgRuVx2yUzinc1AeKzDWNWO
	bFR6aKPRdyS9ghaTev+iKeMZBt3Lqt0nLVrT3M+qXux8b8n2Wj+ZL28lxfWKp5SzMgzoIt+m5Un
	YQbPy8FMOB5azxezE2+Y7SE5ygcd7ajxR06uRwbveA9exNNUrvDaZ7roGGRoTnPuG1oHOFp/l+j
	fV4vSq+ooOMd38QJzGAm5b5xVg9J6vk67nU9yXrqhcBOn7WdlPoAj+XkXPXgo0soBidsQmIYRLI
	7v2o+NmO4jcdoZCMoyASYWBUPuYfHnxIV0bSPt6cx0y2EfIL2OJO8DYOkDASaR8CyvkTLx6WDFJ
	Vl4EWP/p5qkUuowg8/mZ5zPDT2/RhyVZmd4xgu6E=
X-Received: by 2002:a05:690c:e210:20b0:8b3:87a:1e5c with SMTP id
 00721157ae682-8b765a737d7mr73526937b3.4.1797297960833; Mon, 14 Dec 2026
 17:26:00 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214223409.44282-1-evanfengff@gmail.com>
In-Reply-To: <20261214223409.44282-1-evanfengff@gmail.com>
From: CharSyam <charsyam@gmail.com>
Date: Tue, 15 Dec 2026 10:25:49 +0900
X-Gm-Features: Aa3M54pnBu_Lol3LzoBsInDfdFJn89JDCvUn5xFel1Yyn5Vbkn34QRQQGFlDuYw
Message-ID: <CAMrLSE5h5iNiLbpxj_t9gAaF3Q+4RbcHZy7djSGzUsk9iT9R_A@mail.gmail.com>
Subject: Re: [PATCH] ntfs: apply the mount options of a remount
To: Yifan Feng <evanfengff@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Baolin Liu <liubaolin12138@163.com>, ntfs@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Yifan,

I tested the remount-options patch on b327e561ac1e and found a
lost-update case. The patch copies all mounted options when a
reconfiguration context is created, then copies the entire set back in
ntfs_reconfigure(). The VFS only acquires s_umount when applying the
context, so another remount can update the volume in between.

I reproduced this on x86_64 QEMU/KVM with a 256 MiB mkntfs volume. I
created a context with fspick(), remounted with uid=3D1000, then set
gid=3D1001 in the saved context and applied it with fsconfig(). Relevant
lines from the guest console log:

    =3D=3D=3D STALE CONTEXT TEST START =3D=3D=3D
    INITIAL:
    /dev/vda /mnt ntfs
rw,relatime,umask=3D00,iocharset=3Dutf8,case_sensitive,errors=3Dcontinue,mf=
t_zone_multiplier=3D1,native_symlink=3Draw,symlink=3Dwsl,streams_interface=
=3Dnone
0 0
    FSPICK_CONTEXT_CREATED
    AFTER_UID:
    /dev/vda /mnt ntfs
rw,relatime,uid=3D1000,umask=3D00,iocharset=3Dutf8,case_sensitive,errors=3D=
continue,mft_zone_multiplier=3D1,native_symlink=3Draw,symlink=3Dwsl,streams=
_interface=3Dnone
0 0
    STALE_CONTEXT_APPLIED
    AFTER_GID:
    /dev/vda /mnt ntfs
rw,relatime,gid=3D1001,umask=3D00,iocharset=3Dutf8,case_sensitive,errors=3D=
continue,mft_zone_multiplier=3D1,native_symlink=3Draw,symlink=3Dwsl,streams=
_interface=3Dnone
0 0
    BUG: uid=3D1000 lost after stale context applied
    =3D=3D=3D STALE CONTEXT TEST END =3D=3D=3D

With a fresh mount for each case, the same test also lost these
previously applied options:

    LOST fmask: fmask=3D077
    LOST dmask: dmask=3D022
    LOST errors: errors=3Dremount-ro
    LOST windows_names: windows_names
    LOST show_sys_files: show_sys_files
    LOST nohidden: nohidden
    LOST sys_immutable: sys_immutable
    LOST hide_dot_files: hide_dot_files
    LOST discard: discard
    LOST disable_sparse: disable_sparse
    LOST native_symlink: native_symlink=3Drel
    LOST symlink: symlink=3Dnative

The "BUG:" line is emitted by the test script, not by the kernel.
KASAN_GENERIC, UBSAN_BOUNDS, and lockdep were enabled; none reported a
problem. This is an option-state error rather than a memory-safety error.

Could the patch reject a context whose option snapshot has become
stale? A generation counter captured with a consistent snapshot and
checked before applying the options would prevent this loss. Applying
only explicitly supplied options would fix the fspick() example, but
mount(8) can also resubmit previously printed options that may be stale.

Thanks
Daemyung

2026=EB=85=84 12=EC=9B=94 15=EC=9D=BC (=ED=99=94) =EC=98=A4=EC=A0=84 7:34, =
Yifan Feng <evanfengff@gmail.com>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> A remount parses its options into a new struct ntfs_volume, which
> ntfs_reconfigure() never reads.  So a remount accepts every option and
> applies none of them:
>
>   # mount -t ntfs /dev/vda /mnt
>   # mount -o remount,uid=3D1000,windows_names /dev/vda /mnt
>   # grep -c 'uid=3D1000.*windows_names' /proc/mounts
>   0
>   # touch /mnt/PRN
>   # ls /mnt
>   PRN
>
> Start the context of a remount from the options of the mounted volume
> and copy the parsed options to the volume at the end of
> ntfs_reconfigure().  uid, gid and the masks then apply to the inodes
> that are read after the remount.
>
> The character set and the case sensitivity cannot change while the
> volume is mounted.  Accept them with the value in use, which mount(8)
> passes on every remount, and refuse another value, as
> streams_interface and mft_zone_multiplier do.
>
> Fixes: 6251f0b0de7d ("ntfs: update super block operations")
> Signed-off-by: Yifan Feng <evanfengff@gmail.com>
> ---
> On ntfs-next (b327e561ac1e). Tested in QEMU (arm64) on a volume made by
> mkntfs. Before: of 62 option cases, 40 were accepted by a remount and
> not applied. After: the options are applied, shown in /proc/mounts and
> take effect (owner and mode of a file without stored Linux metadata,
> system files in listings, the windows_names check, discards on
> truncate, allocation of holes, setfacl after remount,acl); 6 cases are
> refused on purpose (iocharset, nocase, streams_interface). A remount
> without options and "mount -o remount,ro <dir>", which passes all
> printed options, keep every option. A refused remount changes nothing.
> Remounts in a loop while three processes use the volume, and all of
> the above on a kernel with KASAN and lockdep: no report.
> Inodes that are in memory, the root directory among them, keep their
> owner and mode until they are read again; ntfs3 behaves the same way.
> Found and written with the help of an AI coding assistant.
>
>  fs/ntfs/super.c | 50 +++++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 50 insertions(+)
>
> diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
> index c091825e2c70..dd0bb7fcc3ef 100644
> --- a/fs/ntfs/super.c
> +++ b/fs/ntfs/super.c
> @@ -168,6 +168,14 @@ static int ntfs_parse_param(struct fs_context *fc, s=
truct fs_parameter *param)
>                 break;
>         case Opt_nls:
>         case Opt_charset:
> +               if (fc->purpose =3D=3D FS_CONTEXT_FOR_RECONFIGURE) {
> +                       if (!strcmp(param->string,
> +                                   NTFS_SB(fc->root->d_sb)->nls_map->cha=
rset))
> +                               break;
> +                       ntfs_warning(fc->root->d_sb,
> +                                    "Cannot change iocharset on remount.=
");
> +                       return -EINVAL;
> +               }
>                 if (vol->nls_map)
>                         unload_nls(vol->nls_map);
>                 vol->nls_map =3D load_nls(param->string);
> @@ -295,6 +303,30 @@ static int ntfs_parse_param(struct fs_context *fc, s=
truct fs_parameter *param)
>         return 0;
>  }
>
> +static const unsigned int ntfs_option_flags[] =3D {
> +       NV_ShowSystemFiles, NV_CaseSensitive, NV_SysImmutable,
> +       NV_ShowHiddenFiles, NV_HideDotFiles, NV_CheckWindowsNames, NV_Dis=
card,
> +       NV_DisableSparse, NV_NativeSymlinkRel, NV_SymlinkNative,
> +       NV_StreamsWindows,
> +};
> +
> +static void ntfs_copy_options(struct ntfs_volume *to,
> +                             const struct ntfs_volume *from)
> +{
> +       int i;
> +
> +       to->uid =3D from->uid;
> +       to->gid =3D from->gid;
> +       to->fmask =3D from->fmask;
> +       to->dmask =3D from->dmask;
> +       to->on_errors =3D from->on_errors;
> +       to->mft_zone_multiplier =3D from->mft_zone_multiplier;
> +       to->preallocated_size =3D from->preallocated_size;
> +       for (i =3D 0; i < ARRAY_SIZE(ntfs_option_flags); i++)
> +               assign_bit(ntfs_option_flags[i], &to->flags,
> +                          test_bit(ntfs_option_flags[i], &from->flags));
> +}
> +
>  static int ntfs_sync_volume_dirty_state(struct ntfs_volume *vol);
>
>  static int ntfs_reconfigure(struct fs_context *fc)
> @@ -305,6 +337,11 @@ static int ntfs_reconfigure(struct fs_context *fc)
>
>         ntfs_debug("Entering with remount");
>
> +       if (NVolCaseSensitive(fc->s_fs_info) !=3D NVolCaseSensitive(vol))=
 {
> +               ntfs_warning(sb, "Cannot change case sensitivity on remou=
nt.");
> +               return -EINVAL;
> +       }
> +
>         err =3D sync_filesystem(sb);
>         if (err) {
>                 ntfs_warning(sb, "Failed to sync the filesystem.");
> @@ -415,6 +452,17 @@ static int ntfs_reconfigure(struct fs_context *fc)
>                 }
>         }
>
> +       ntfs_copy_options(vol, fc->s_fs_info);
> +       if (fc->sb_flags & SB_POSIXACL)
> +               sb->s_flags |=3D SB_POSIXACL;
> +       if (NVolDisableSparse(vol))
> +               vol->preallocated_size =3D 0;
> +       if (NVolDiscard(vol) && !bdev_max_discard_sectors(sb->s_bdev)) {
> +               ntfs_warning(sb,
> +                       "Discard requested but device does not support di=
scard.  Discard disabled.");
> +               NVolClearDiscard(vol);
> +       }
> +
>         ntfs_debug("Done.");
>         return 0;
>  }
> @@ -3008,6 +3056,8 @@ static int ntfs_init_fs_context(struct fs_context *=
fc)
>
>         NVolSetShowHiddenFiles(vol);
>         NVolSetCaseSensitive(vol);
> +       if (fc->purpose =3D=3D FS_CONTEXT_FOR_RECONFIGURE)
> +               ntfs_copy_options(vol, NTFS_SB(fc->root->d_sb));
>         init_rwsem(&vol->mftbmp_lock);
>         init_rwsem(&vol->lcnbmp_lock);
>         mutex_init(&vol->volume_label_lock);
>
> base-commit: b327e561ac1e6a63d6a718ea05534089d68a1534
> --
> 2.39.3 (Apple Git-146)
>
