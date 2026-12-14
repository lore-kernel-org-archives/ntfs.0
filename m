Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288504;
	b=28oKAKrlDXLiM2tsCXxok9x+DxDJvwm9hvhR/4W+/5nU2QBHJmg/ctdChUR47ObVrFHK
	 oHNPCzLQHYqtEYaWX1cxifx63xKHfeSQntwfqeIhNYIsWI2dvVtfv8PGz5Ppfb9THsSJi
	 uyHM3aQhVZQ+uKre1MWO55sug5cCQ55hr58IeqhR1eBOIJnUkK6UnNyQ9xkMk+lax1Qo0
	 xLSQBGFOuyve+PRe/5w8iwoZ7Kp9vTb9C1DPPypczjLxpQ7Q5kUSLZrT16Pxh6bGdCnqS
	 iOoF7ngAESZjKpKgumi5eQL6InSZk2BbPx1if+VFvV1/P5nkoIk0ctAIR8mvl1Xwv2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288504;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=P7eJBXRIiN7WAhlGDBzAabPhVoXThn+zf0Nh9YfOE0c=;
	b=orm1RlrRJB0hqmYWvWIBYWkDQRpxtb09oHLiPVmh9fo2DixNVlsfShdfYEKlkQ5K2uku
	 AzEdpXr0BUy0t6Duq4zlZHDtEnyUf36fdiNH6/WZZEU/QYErTKgvXsqhaNj6LTwHqtvsI
	 GIOgZXX4Z51zj+PPQM5cqUkDKYAsoMoi3e4ouHlvQAdAxbg9xyI9sxV74X5pZog3zkSpo
	 S0ZNhcj2fRbpeJQFALKc4uBdbF++44n0fMtWs9ykzANSWR2+C4PJH0cOxkBAgMOpmmoTA
	 f3+dpweCxK3z+IE3sJne7lyEixEnIrFOAef1ZRwzwUlUSC39HkWdXxlua+A5/Hn3TKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mVVQw0dB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA8D7606A31D
	for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 22:48:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mVVQw0dB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A07F41F00936;
	Mon, 14 Dec 2026 22:48:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797288503;
	bh=P7eJBXRIiN7WAhlGDBzAabPhVoXThn+zf0Nh9YfOE0c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mVVQw0dB3H6SWsHALiB33vQCT+TT1oB/u/k7sp9jOB7geGtYZt9fktkHUAB9JizaX
	 BuUxwmtHzrr82MaPPQHb8E4m8IUj2r4USc77cEnvPpW5mx38l4f5OGKZBBwwVTxuge
	 oYETzUv6pHOp+icyAAMEhQU5vj/Q3yqXzs63wsTpvu4YhPmiqN9r9RoGAXxeUdFw9V
	 oXug0630vQHGrgzhMYZDy6D00bmj0T8D1YxF2DaTL4YqfhJ+Hv2AxMqWYtLyw7p+Ky
	 6IwxYZiHhbEToTzJD8x8/YXhppd3HJCXSTFpo7wqzZnq+KPGK+PueoXXlIHc2i3eTU
	 xNT9+WzVi968g==
Message-ID: <sashiko-outbox-269577@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: apply the mount options of a remount
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifan Feng" <evanfengff@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261214223409.44282-1-evanfengff@gmail.com>
References: <20261214223409.44282-1-evanfengff@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 22:48:23 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] ntfs: vol->preallocated_size race corrupts MFT data_size vs
  allocated_size
- [Medium] ntfs: ntfs_parse_param() rejects valid NLS charset aliases on
  remount
- [Medium] ntfs: remount boolean flags latch one-way and Opt_sparse is a
  no-op
- [Medium] ntfs: ntfs_reconfigure() sets SB_POSIXACL without
  CONFIG_NTFS_FS_POSIX_ACL
- [Medium] ntfs: unchecked nls_map dereference in ntfs_parse_param() on
  remount
- [Medium] ntfs: unlocked option snapshot in ntfs_init_fs_context()
  loses remounts
- [Medium] ntfs: unsynchronized sb->s_flags |=3D SB_POSIXACL races in
  ntfs_reconfigure()
- [Medium] ntfs: unlocked option stores in ntfs_copy_options() race with
  readers
- [Medium] ntfs: ntfs_reconfigure() leaves cached system inodes and
  root_ino stale
- [Low] ntfs: ntfs_reconfigure() transiently exposes NV_Discard on
  non-discard bdev
--

commit 4ac8dc7094c99f241a8d114c778648526d253038
Author: Yifan Feng <evanfengff@gmail.com>

ntfs: apply the mount options of a remount

This patch initializes a remount fs_context from the mounted volume's
options, copies the parsed options back to the live volume in
ntfs_reconfigure(), and rejects iocharset and case-sensitivity changes on
remount.

> diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
> index c091825e2c706..dd0bb7fcc3ef9 100644
> --- a/fs/ntfs/super.c
> +++ b/fs/ntfs/super.c
> @@ -168,6 +168,14 @@ static int ntfs_parse_param(struct fs_context *fc, s=
truct fs_parameter *param)
>  		break;
>  	case Opt_nls:
>  	case Opt_charset:
> +		if (fc->purpose =3D=3D FS_CONTEXT_FOR_RECONFIGURE) {
> +			if (!strcmp(param->string,
> +				    NTFS_SB(fc->root->d_sb)->nls_map->charset))
> +				break;
> +			ntfs_warning(fc->root->d_sb,
> +				     "Cannot change iocharset on remount.");
> +			return -EINVAL;
> +		}
>  		if (vol->nls_map)
>  			unload_nls(vol->nls_map);
>  		vol->nls_map =3D load_nls(param->string);

[Severity: Medium]
Will this reject valid NLS charset aliases on remount?

On initial mount, load_nls() -> find_nls() matches both nls->charset and
nls->alias (for example, iocharset=3Dsjis loads cp932 with alias sjis).
Comparing param->string only against nls_map->charset fails a remount with
-EINVAL whenever it passes the same alias used at mount time.

[Severity: Medium]
Can NTFS_SB(fc->root->d_sb)->nls_map be NULL here?

During mount via fsopen()/fsconfig(), a failed iocharset parse unloads
vol->nls_map and leaves it NULL while vfs_fsconfig_locked() stays in
FS_CONTEXT_CREATE_PARAMS.  ntfs_fill_super() tolerates vol->nls_map =3D=3D =
NULL
and mounts a volume without a volume label cleanly, so a later remount with
iocharset or nls triggers a NULL pointer dereference.

> @@ -295,6 +303,30 @@ static int ntfs_parse_param(struct fs_context *fc, s=
truct fs_parameter *param)
>  	return 0;
>  }
> =20
> +static const unsigned int ntfs_option_flags[] =3D {
> +	NV_ShowSystemFiles, NV_CaseSensitive, NV_SysImmutable,
> +	NV_ShowHiddenFiles, NV_HideDotFiles, NV_CheckWindowsNames, NV_Discard,
> +	NV_DisableSparse, NV_NativeSymlinkRel, NV_SymlinkNative,
> +	NV_StreamsWindows,
> +};
> +
> +static void ntfs_copy_options(struct ntfs_volume *to,
> +			      const struct ntfs_volume *from)
> +{
> +	int i;
> +
> +	to->uid =3D from->uid;
> +	to->gid =3D from->gid;
> +	to->fmask =3D from->fmask;
> +	to->dmask =3D from->dmask;
> +	to->on_errors =3D from->on_errors;
> +	to->mft_zone_multiplier =3D from->mft_zone_multiplier;
> +	to->preallocated_size =3D from->preallocated_size;
> +	for (i =3D 0; i < ARRAY_SIZE(ntfs_option_flags); i++)
> +		assign_bit(ntfs_option_flags[i], &to->flags,
> +			   test_bit(ntfs_option_flags[i], &from->flags));
> +}

[Severity: Medium]
Do these unlocked stores race with concurrent readers of vol->uid, vol->gid,
vol->on_errors, and the masks?

Previously these fields were immutable after mount, so readers do not hold
sb->s_umount or use READ_ONCE().  ntfs_read_locked_inode() checks
uid_valid(vol->uid) and then reads vol->uid again, so a concurrent remount
setting INVALID_UID (such as uid=3D4294967295) can assign INVALID_UID to a
live inode.  ntfs_handle_error() also reads vol->on_errors up to three times
in an if/else-if chain and can skip all branches if the policy changes
mid-check, while ntfs_show_options() can emit inconsistent /proc/mounts
output.

[ ... ]

> @@ -415,6 +452,17 @@ static int ntfs_reconfigure(struct fs_context *fc)
>  		}
>  	}
> =20
> +	ntfs_copy_options(vol, fc->s_fs_info);

[Severity: Medium]
Does updating vol without refreshing cached inodes leave FILE_ATTR_SYSTEM
inodes and vol->root_ino out of sync with the remount options?

S_IMMUTABLE for FILE_ATTR_SYSTEM inodes is only set in
ntfs_read_locked_inode(), so any open or referenced system inode remains
mutable via VFS after remount,sys_immutable even while ntfs_fileattr_set()
checks NVolSysImmutable() directly.  In addition, vol->root_ino is pinned by
ihold() and sb->s_root for the lifetime of the mount, so remount changes to
uid, gid, or dmask never take effect on the root directory.

> +	if (fc->sb_flags & SB_POSIXACL)
> +		sb->s_flags |=3D SB_POSIXACL;

[Severity: Medium]
Should setting SB_POSIXACL here be guarded by CONFIG_NTFS_FS_POSIX_ACL?

A legacy mount(NULL, target, NULL, MS_REMOUNT | MS_POSIXACL, NULL) keeps
SB_POSIXACL in fc->sb_flags without calling ntfs_parse_param().  When
CONFIG_FS_POSIX_ACL=3Dy and CONFIG_NTFS_FS_POSIX_ACL=3Dn, inode->i_op->set_=
acl
is NULL, so every later ntfs_setattr() on a non-symlink fails with
-EOPNOTSUPP in posix_acl_chmod() after ntfs_setattr_size() and
setattr_copy() have already modified the inode.

[Severity: Medium]
Can this non-atomic read-modify-write on sb->s_flags drop SB_RDONLY set
concurrently by ntfs_handle_error()?

CPU0                              CPU1
ntfs_reconfigure()                ntfs_handle_error()
  load sb->s_flags
                                    sb->s_flags |=3D SB_RDONLY
  store sb->s_flags | SB_POSIXACL <-- SB_RDONLY lost

ntfs_handle_error() modifies sb->s_flags without holding sb->s_umount, so
the lost update can leave a corrupted volume writable despite
errors=3Dremount-ro.  This also races with the two unsynchronized checks of
sb->s_flags & SB_POSIXACL in __ntfs_create(), which can skip default ACL
inheritance while leaving S_NOSEC unset.

> +	if (NVolDisableSparse(vol))
> +		vol->preallocated_size =3D 0;

[Severity: High]
Can updating vol->preallocated_size on a live writable mount corrupt on-disk
MFT metadata?

During an rw-to-rw remount, reconfigure_super() does not quiesce writers,
and ntfs_expand_for_write() reads vol->preallocated_size twice without
READ_ONCE() or locking:

CPU0 (extending write)            CPU1 (remount)
ntfs_expand_for_write()
  check end < allocated +
        vol->preallocated_size
                                  ntfs_reconfigure()
                                    vol->preallocated_size =3D 0
  prealloc_size =3D allocated +
        vol->preallocated_size    <-- non-zero, but < end
  ntfs_non_resident_attr_expand()
    first_free_vcn from
      prealloc_size (skips alloc)
    write data_size =3D end to MFT  <-- data_size > allocated_size

Because prealloc_size is non-zero yet smaller than end,
ntfs_non_resident_attr_expand() skips cluster allocation while still writing
data_size =3D end into the MFT record.  vol->preallocated_size is also a
64-bit loff_t subject to tearing on 32-bit architectures, and between
ntfs_copy_options() and the zeroing here, NV_DisableSparse is set while
preallocated_size is still non-zero.

> +	if (NVolDiscard(vol) && !bdev_max_discard_sectors(sb->s_bdev)) {
> +		ntfs_warning(sb,
> +			"Discard requested but device does not support discard.  Discard disa=
bled.");
> +		NVolClearDiscard(vol);
> +	}

[Severity: Low]
Does copying options to vol before checking bdev_max_discard_sectors()
transiently expose NV_Discard on devices without discard support?

Between ntfs_copy_options() and NVolClearDiscard(vol), concurrent cluster
frees in ntfs_cluster_free_from_rl_nolock() can observe NVolDiscard(vol)
and pass bdev_discard_granularity() =3D=3D 0 into ALIGN()/ALIGN_DOWN(), and=
 a
concurrent ntfs_init_fs_context() can snapshot NV_Discard for a later
remount.  Normalizing NV_Discard (and preallocated_size) on fc->s_fs_info
before copying to vol avoids this window.

[ ... ]

> @@ -3008,6 +3056,8 @@ static int ntfs_init_fs_context(struct fs_context *=
fc)
> =20
>  	NVolSetShowHiddenFiles(vol);
>  	NVolSetCaseSensitive(vol);
> +	if (fc->purpose =3D=3D FS_CONTEXT_FOR_RECONFIGURE)
> +		ntfs_copy_options(vol, NTFS_SB(fc->root->d_sb));
>  	init_rwsem(&vol->mftbmp_lock);
>  	init_rwsem(&vol->lcnbmp_lock);
>  	mutex_init(&vol->volume_label_lock);

[Severity: Medium]
Does copying the mounted flags into the reconfigure context turn every
boolean mount flag into a one-way latch?

Because ntfs_parameters[] declares flag options (show_sys_files,
disable_sparse, sys_immutable, nohidden, hide_dot_files, windows_names, acl,
discard, etc.) with fsparam_flag instead of fsparam_flag_no, fs_parse()
rejects negated forms with -EINVAL and the clearing branches in
ntfs_parse_param() are unreachable.  In addition, Opt_sparse is an empty
break rather than clearing NV_DisableSparse, so once disable_sparse is set,
remount,sparse and remount,preallocated_size=3DN succeed silently while
vol->preallocated_size stays forced to 0; similarly, ntfs_reconfigure() only
ORs SB_POSIXACL and never clears it.

[Severity: Medium]
Can snapshotting the live volume options in ntfs_init_fs_context() without
sb->s_umount lose concurrent remount updates?

CPU0 (remount,uid=3D1000)           CPU1 (remount,windows_names)
do_remount()                      do_remount()
  ntfs_init_fs_context()            ntfs_init_fs_context()
    snapshot old options              snapshot old options
  down_write(&sb->s_umount)
  ntfs_reconfigure()
    vol->uid =3D 1000
  up_write(&sb->s_umount)
                                    down_write(&sb->s_umount)
                                    ntfs_reconfigure()
                                      ntfs_copy_options(vol, stale)
                                      <-- vol->uid reverted to INVALID_UID

Both do_remount() and fspick() call ntfs_init_fs_context() before taking
sb->s_umount, and an fspick() descriptor can hold a stale snapshot across
any number of intervening remounts.  The unlocked reads in
ntfs_init_fs_context() also race with concurrent stores in
ntfs_reconfigure(), including 64-bit tearing of preallocated_size on 32-bit
architectures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214223409.4428=
2-1-evanfengff@gmail.com?part=3D1
