Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797369185;
	b=IjXjbYUJ8TmenlikRezhzrCwhZmPrM87rZlrFm7Navo+h9Uc9iYkGxG15o7FyyzEMyCL
	 UbtZsV7l/Yd7xpisCrTzPih1eht6KY2pumYv1RFM+J+ei43SOEr69Kp6HEq1e+N2vcTg8
	 M0V5SXJxOWU7CTw+3xej9ItdknX0IPdOVD0EeGKQdtlF2n+85Lwd0UOlY2vX441mTkJnb
	 Ynwx2S8f098rSo/H28I9+b9QWcJlzL7kQRC/jPbs3xOnSkK268gpSs9h+g1c7gDK3Kv2S
	 nDXtQ8eDKVyJbmHtUCaSG7nWE5UHvW1ljYTnk9r552eTeKBZTMM3k4X8/jMNIRVlwBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797369185;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IzCIgEa0L1AQYuKu+75Ti11UaJPMttqzSbIE27waRYw=;
	b=B+/9yHZkxcBD5MOTR0h28ihqPu4Ux3cByVJI9A3Ig5m0LMELZRohJq3SobPKM8suEUvW
	 jb2ayYd9dZvvAbSMWS0si1ffELvwSo0RupniUeSkxLb+sUvKdi5nn4tEbVjPPG9tTHJvL
	 Rgdqkza/WvWrpRwYhLAFczyOwkipzk9fHG/RbZDKIpIuhc6E0KFxgrMSOArkWCtsHBR6j
	 UblsptGGEcxjpOlUS9Caqhp6XYmY5VhJ2ucsNltLbSI3OT3WY81/IMQVMqP8Rrmh64bjs
	 6yChL/uzcsTzrb5A90wUkWCKxw6JVXyX+fhXXKMqATmd3lx0xId1+n+smpTKF5MjB3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0IPGeG+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82822606A31D
	for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 21:13:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0IPGeG+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 051391F00936;
	Tue, 15 Dec 2026 21:13:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797369185;
	bh=IzCIgEa0L1AQYuKu+75Ti11UaJPMttqzSbIE27waRYw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I0IPGeG+Hz2SFfO7celgOISKhGrLfSlOFLSqPCpOQ8+fS1A9B4g7fPhkvbtNmkL6c
	 po3mFwGETNwuimOmpyxUenJE4jWUQ1h0750hW3tAh1iPXCUKSZ7fjVRR9TvNNK77Vr
	 UN8cC16XEQ5I0Gi2oZCKdEa00xMAcb2m7n+j6cqXgYNRD0CNtcj00xKIHGXWmp9KWd
	 WgCxI6neTN/8F3K18pUMrmj49H0uR+6/32Njkw7Gaq4j6UeSPZH0uSBId03CjPuW6+
	 29kYhtJ1Vwutd4tQCYBWEdLsFoSyd7WQAnJk9C72Zz+X7wOTrElnjVoOlTlQ6ywdrk
	 wPkEUQ3bQsgIA==
Message-ID: <sashiko-outbox-271457@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ntfs: apply the mount options of a remount
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifan Feng" <evanfengff@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261215210057.38494-1-evanfengff@gmail.com>
References: <20261215210057.38494-1-evanfengff@gmail.com>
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
Date: Tue, 15 Dec 2026 21:13:04 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] ntfs: vol->preallocated_size race corrupts MFT data_size vs
  allocated_size
- [Medium] ntfs: ntfs_reconfigure() sets SB_POSIXACL without
  CONFIG_NTFS_FS_POSIX_ACL
- [Medium] ntfs: ntfs_parse_param() rejects valid NLS charset aliases on
  remount
- [Medium] ntfs: remount boolean flags latch one-way and Opt_sparse is a
  no-op
- [Medium] ntfs: unchecked nls_map->charset dereference in
  ntfs_parse_param()
- [Medium] ntfs: unsynchronized sb->s_flags |=3D SB_POSIXACL races in
  ntfs_reconfigure()
- [Medium] ntfs: unlocked option stores in ntfs_apply_options() race
  with readers
- [Medium] ntfs: ntfs_reconfigure() leaves cached system inodes and
  root_ino stale
- [Low] ntfs: ntfs_reconfigure() transiently exposes NV_Discard on
  non-discard bdev
--

commit 20b9c4330cab759c9fb2f2b152e56fcc800bda1f
Author: Yifan Feng <evanfengff@gmail.com>

ntfs: apply the mount options of a remount

This commit records which mount options are specified during a remount
and applies them to the live ntfs_volume at the end of
ntfs_reconfigure().  It also rejects remounts that attempt to change the
character set or case sensitivity.

> diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
> index 1e60d68e376dc..f482a492c6552 100644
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

[Severity: Medium]
Does this reject remounts that pass an NLS charset alias?

On initial mount, load_nls() matches both nls->charset and nls->alias
(for example sjis for cp932), storing the canonical name in
nls_map->charset and the alias in nls_map->alias.  Comparing only against
nls_map->charset causes a remount passing the same alias used at mount
time to fail with -EINVAL.

[Severity: Medium]
Can NTFS_SB(fc->root->d_sb)->nls_map be NULL here?

When mounting via fsopen()/fsconfig(), a failed iocharset=3D option in
ntfs_parse_param() unloads vol->nls_map and overwrites it with NULL
before returning -EINVAL.  Because vfs_fsconfig_locked() leaves fc->phase
in FS_CONTEXT_CREATE_PARAMS and ntfs_fill_super() tolerates a NULL
nls_map, a subsequent FSCONFIG_CMD_CREATE on a volume without a label
mounts with nls_map =3D=3D NULL, leading to a NULL pointer dereference when
remounting with iocharset=3D or nls=3D.

[ ... ]

> @@ -292,19 +300,70 @@ static int ntfs_parse_param(struct fs_context *fc, =
struct fs_parameter *param)

[ ... ]

> +static const struct {
> +	u8 opt;
> +	u8 flag;
> +} ntfs_flag_options[] =3D {
> +	{ Opt_show_sys_files, NV_ShowSystemFiles },
> +	{ Opt_show_meta, NV_ShowSystemFiles },
> +	{ Opt_sys_immutable, NV_SysImmutable },
> +	{ Opt_nohidden, NV_ShowHiddenFiles },
> +	{ Opt_hide_dot_files, NV_HideDotFiles },
> +	{ Opt_check_windows_names, NV_CheckWindowsNames },
> +	{ Opt_discard, NV_Discard },
> +	{ Opt_disable_sparse, NV_DisableSparse },
> +	{ Opt_native_symlink, NV_NativeSymlinkRel },
> +	{ Opt_symlink, NV_SymlinkNative },
> +};

[Severity: Medium]
Can any of these boolean mount flags ever be turned off on remount?

Every boolean option in ntfs_parameters[] uses fsparam_flag() instead of
fsparam_flag_no(), so fs_parse() rejects no-prefixed negation with
-EINVAL and the clearing branches in ntfs_parse_param() are unreachable.
Because ntfs_apply_options() preserves unnamed options, every boolean
flag latches one-way until unmount.

Even for disable_sparse, which has the Opt_sparse counterpart, case
Opt_sparse is a no-op and is absent from ntfs_flag_options[], so
remounting with sparse returns 0 while leaving NV_DisableSparse set and
keeping vol->preallocated_size forced to 0.  SB_POSIXACL in
ntfs_reconfigure() is likewise only ever ORed into sb->s_flags.

> +
> +static void ntfs_apply_options(struct ntfs_volume *vol,
> +			       const struct ntfs_volume *new)
> +{
> +	unsigned long opts =3D new->remount_opts;
> +	int i;
> +
> +	if (opts & BIT(Opt_uid))
> +		vol->uid =3D new->uid;
> +	if (opts & BIT(Opt_gid))
> +		vol->gid =3D new->gid;
> +	if (opts & (BIT(Opt_umask) | BIT(Opt_fmask)))
> +		vol->fmask =3D new->fmask;
> +	if (opts & (BIT(Opt_umask) | BIT(Opt_dmask)))
> +		vol->dmask =3D new->dmask;
> +	if (opts & BIT(Opt_errors))
> +		vol->on_errors =3D new->on_errors;

[Severity: Medium]
Do these unlocked stores race with concurrent readers that do not hold
sb->s_umount?

ntfs_handle_error() reads vol->on_errors up to three times in an
if / else if chain without READ_ONCE().  If a remount changes
vol->on_errors between checks (for example from ON_ERRORS_PANIC to
ON_ERRORS_REMOUNT_RO), all three branches can evaluate false and
filesystem error handling is silently skipped.

Similarly, ntfs_read_locked_inode() and __ntfs_create() read vol->uid and
vol->gid twice without synchronization, so a remount setting INVALID_UID
or INVALID_GID between uid_valid() and the assignment can store an
invalid ID into vi->i_uid or vi->i_gid (and persist it in on-disk WSL
EAs).  ntfs_show_options() also re-reads these fields and fmask/dmask
without locking, which can emit inconsistent or duplicate options in
/proc/mounts.

> +	if (opts & BIT(Opt_preallocated_size))
> +		vol->preallocated_size =3D new->preallocated_size;

[Severity: High]
Can updating vol->preallocated_size without synchronization corrupt
on-disk MFT metadata?

During an rw-to-rw remount, reconfigure_super() does not quiesce writers,
and ntfs_expand_for_write() reads vol->preallocated_size twice without
locking or READ_ONCE():

CPU0                                CPU1
ntfs_expand_for_write()
  end < ni->allocated_size +
        vol->preallocated_size
  (8192 < 4096 + 65536 -> true)
                                    ntfs_reconfigure()
                                      vol->preallocated_size =3D 0
  prealloc_size =3D ni->allocated_size
                  + vol->preallocated_size
  (4096 + 0 =3D 4096 < end)
  ntfs_non_resident_attr_expand()
    first_free_vcn from prealloc_size
    skips cluster allocation        <-- data_size > allocated_size

Because prealloc_size is non-zero yet smaller than newsize,
ntfs_non_resident_attr_expand() computes first_free_vcn from
prealloc_size, skips cluster allocation, and still writes data_size =3D
newsize (> allocated_size) into the MFT record.

Plain 64-bit stores to loff_t also tear on 32-bit architectures.  In
addition, ntfs_reconfigure() zeroes vol->preallocated_size only after
ntfs_apply_options() has already exposed NV_DisableSparse together with
a non-zero vol->preallocated_size.

[ ... ]

> @@ -415,6 +474,17 @@ static int ntfs_reconfigure(struct fs_context *fc)
>  		}
>  	}
> =20
> +	ntfs_apply_options(vol, new);

[Severity: Medium]
Does ntfs_reconfigure() leave already-cached FILE_ATTR_SYSTEM inodes and
vol->root_ino with stale flags and ownership?

S_IMMUTABLE is set from NV_SysImmutable only in ntfs_read_locked_inode(),
so referenced cached FILE_ATTR_SYSTEM inodes remain mutable via VFS
writes or unlinks after remount,sys_immutable even though
ntfs_fileattr_set() checks NVolSysImmutable() directly and treats them as
forced-immutable.

In addition, vol->root_ino is pinned for the lifetime of the mount by
ntfs_fill_super(), so remount changes to uid, gid, or dmask can never
take effect on the root directory via reload.

> +	if (fc->sb_flags & SB_POSIXACL)
> +		sb->s_flags |=3D SB_POSIXACL;

[Severity: Medium]
Can legacy mount(2) with MS_REMOUNT | MS_POSIXACL enable SB_POSIXACL when
CONFIG_NTFS_FS_POSIX_ACL is disabled?

path_mount() forwards MS_POSIXACL into fc->sb_flags without invoking
ntfs_parse_param(), and this check is not guarded by
CONFIG_NTFS_FS_POSIX_ACL or new->remount_opts & BIT(Opt_acl).  With
CONFIG_FS_POSIX_ACL=3Dy and CONFIG_NTFS_FS_POSIX_ACL=3Dn,
inode->i_op->set_acl is NULL, so every later non-symlink ntfs_setattr()
fails in posix_acl_chmod() with -EOPNOTSUPP after mutating the in-memory
inode, and mode_strip_umask() stops stripping current_umask() on new
files while ntfs_init_acl() is compiled out.

[Severity: Medium]
Can this plain read-modify-write on sb->s_flags clobber a concurrent
SB_RDONLY update from ntfs_handle_error()?

ntfs_handle_error() sets sb->s_flags |=3D SB_RDONLY under errors=3Dremount-=
ro
without holding sb->s_umount:

CPU0                                CPU1
ntfs_reconfigure()
  load sb->s_flags (SB_RDONLY=3D0)
                                    ntfs_handle_error()
                                      sb->s_flags |=3D SB_RDONLY
  store sb->s_flags | SB_POSIXACL   <-- SB_RDONLY lost

With fspick() (where fc->sb_flags_mask is 0), reconfigure_super()
preserves the overwritten sb->s_flags, leaving an errored filesystem
writable.

Setting SB_POSIXACL concurrently also races with the two separate checks
of sb->s_flags & SB_POSIXACL in __ntfs_create(), which can skip
ntfs_init_acl() while still leaving S_NOSEC unset.  Setting
fc->sb_flags_mask |=3D SB_POSIXACL and letting reconfigure_super() update
sb->s_flags avoids the unlocked store here.

> +	if (NVolDisableSparse(vol))
> +		vol->preallocated_size =3D 0;
> +	if (NVolDiscard(vol) && !bdev_max_discard_sectors(sb->s_bdev)) {
> +		ntfs_warning(sb,
> +			"Discard requested but device does not support discard.  Discard disa=
bled.");
> +		NVolClearDiscard(vol);
> +	}

[Severity: Low]
Does publishing NV_Discard in ntfs_apply_options() before checking
bdev_max_discard_sectors() transiently expose discard on a device that
does not support it?

Between ntfs_apply_options() and NVolClearDiscard() (widened by
ntfs_warning()), concurrent cluster frees in
ntfs_cluster_free_from_rl_nolock() observe NVolDiscard(vol) and pass a
zero discard granularity to ALIGN()/ALIGN_DOWN(), and /proc/mounts can
transiently report discard.  Checking and clearing NV_Discard on new
before calling ntfs_apply_options() avoids exposing the invalid state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215210057.3849=
4-1-evanfengff@gmail.com?part=3D1
