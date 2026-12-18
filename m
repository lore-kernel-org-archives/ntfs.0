Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797575805;
	b=t08fnYzlwt6nmSfkU3jlOuLn3zuTUNNDRehLFLLXWm3c4oeuHmAKyK0krMSX/4KY423L
	 TtwaCtw8o01DKODtxB17VgGJCXFkJjDf2cb8Qz6EC1aJKUyOd/fcNR/VPJDsuDZ2MegzH
	 YmHBsJZ2bQVkJlCQOFb9Ol5ONhFWXU9Hj0NfcZaapfvuiWl4uACwoMisNVHUi2D1ArGs6
	 yiAMJQmbOC1QUj3oaxknl2/1hjz7qIf7bTBE7VHmIqI/yrMg59DUvguAaBIqUdxdmBebQ
	 xILL4Gb4vmCyJedSYKJxBtCAPgpbB19NnR5XvIM9h+E52BSbv+eQdfxxAYEor6zbFfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wIctXWYTvLTGnCNs4BE1nPi1IcEGJCMt0mJyJCS3mfU=;
	b=qCSBN6e3Rsxm89M5+JxwKtTtwd8vX8okM50sppKI3M8oS0K6avBNI9yuPyj5Bx/kQJfl
	 JzEWjWbR0YkFyUWcNaaEW3sgjT4mvMFvXz8QmxHdShjwVlwWzfnbbGGUFnj6gczpCI7ny
	 TkgNL20cn6ystiDnpuVeQC++DCVvhVBynprTtgjeZS4gy/M/Ulwfvb7XrE63RyvyDxTqk
	 694U65IDuD5ungY+RVpukmyI4HxaUTeRueU7//i71tH+l8P+lVppLgJuuaUu2PRbhmB4e
	 7ErGlYXXnOrKq2EYPkYk9926IoYZOu8iMtIG5mM8Es2s9PqFAUwjhY6TZ51lgGZlw1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rQmOdPTO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D9C606A31D
	for <ntfs@lists.linux.dev>; Fri, 18 Dec 2026 06:36:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66D9C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rQmOdPTO
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-680b4095ddaso1657904d50.0
        for <ntfs@lists.linux.dev>; Thu, 17 Dec 2026 22:36:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797575804; cv=none;
        d=google.com; s=arc-20260327;
        b=kym5KFLCQJSnWl/QITXlZfekNwnmFEG1+TAI++HlLo2MqEXo5L+pId9AgX/3Slx3Yh
         +bXvBDuLhrGpsqe7tfNPIyH2obWyjcojiwvbgiVOotXRQKTL5m26aDyjteSJzKbwesQf
         HJQ3HxpXLJkn8JDUY6h3VPtCqb3OulE1VhS71Qw+7oVZgmLhZmIPFFqYBaEeSGu/qZp5
         Sh2grtZib9fKySvQWgf6tGkbT34BFFFrdqRdt7bSd01yVyOfgZ6jxdIwaJ4GE9c/gN52
         795b3TYHmRC4HM7M2RP/DiA0fLU/4v4hQx/76J6Z/wf/twlvnXJu5Q7nqWW6JD/xefzM
         oh3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wIctXWYTvLTGnCNs4BE1nPi1IcEGJCMt0mJyJCS3mfU=;
        fh=yUpAU0p48geJdclVFAeqELoVH1y72ns95/STGJbxnm4=;
        b=Uc6hbBqzel2h4ycM6Ohow2XJkb1i7nn1Z0zkRJu63n5TKcYIgft4SqygiN09XEUw/S
         6trsp19fm0gTxmY4gP4IB75kwxfOwsYFb254DbcZJcNrCCZKOw8sQrQkZqOsiVIAab1h
         Yv0RcBhwStv2gDtCYnkampBpfsZ+WhOaV28TOH0+ebRTlc4K9ufFEpNLN9JthWi4alOY
         GSFATg6LWwJpVRVbEcfggx5ii58yRW1DRqh7eXC7gkVuEgAHp0oRM+ImDHVUPaePc1p2
         YnoSPahUdwh2TKx6L/CohwNu8TgOqcRqbYCP1Zu9GAAzshU2ROxRt5A7j2Kngj5gUccU
         Kt4g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797575804; x=1798180604; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wIctXWYTvLTGnCNs4BE1nPi1IcEGJCMt0mJyJCS3mfU=;
        b=rQmOdPTO2ojioNJTgPJEAvUwfFk6HuJmWZ1H47RGRFNKNqILnnrHGrt+X+6bpfRAh+
         obfyZCi7rZyg4va3TroUtL4PTYH+mJBXTnf5TOdNlMd9tSDEu84uTlB9jiwP/oOWzY9X
         lGWLazDvTJivHMFljMaW3Z3RYfKVIYKQJU8hkTIUtu12umhGpHki8q+xVEl9UgcPZEWN
         2KQ5JtXwTTyQLu0vtffwtTmzHbMNi2JXNbxh9gOLBDOHZmhIc+hgYUP5jyarvsvRUwYG
         4PpHc2HI1WpBm52Tphg4Gmn0fwQrmynp9KkasWN3QkOMXrcKVrV/lVQM2kw9KqwRC06N
         5Gmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797575804; x=1798180604;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wIctXWYTvLTGnCNs4BE1nPi1IcEGJCMt0mJyJCS3mfU=;
        b=vGGCQApNrNAUIM6PFrxU+TwE3V0ykQRfsYxywncHG1x3D9vXHYVfsajxjm/rmgXLum
         HYfcK15jxg3ksXQnGSwNwCfsxaKkEyVkFXvn9Kcfu/1VghVpNn81d1NaroJhNp18qpJ0
         pWHkteSj1UZbZEr0RokHNW6kQuOqCTB7fwAZbNkAEpKQ/BMEBVGBnR6zllaVv6aGmHwJ
         1c/8k0q5zVJ489ZuWZER7DwqW4SuWDRV4Q//gKRRar7vJfPPHiVake5RrF6sB06PQFqL
         EteLGDENTPcdgkHjVn5QvciqBxFN9e5UNOsGsOkR7Tqi+HuiTrliN5tTlbdF/R0NFXZA
         6N3w==
X-Forwarded-Encrypted: i=1; AL+hErEcVL4qo60fGcHFRbBTediigA50dxIv7V545nYeJIuONt4kAVU7d5/NokLP7o1/qTfDSXC4@lists.linux.dev
X-Gm-Message-State: AB4q+uFbk0v3WhwwaOjwgYA2AKsH58RwSW4045QXRb4KFvYeJe89mE+5
	LQN+kQWxCVrEeX+mmSHPa8qR7YgviD1gZaTWdA2uzL/RIAUevdK1HbWXTbDzifhGoa9nimvXChq
	NJvSqHgJ2+yanVBCPiT/+xiKjws0eMF8=
X-Gm-Gg: AZFdTZd1wJcK6HH+aiKJfMpbKNZvUpk7tF2Nb4eM2tcIYfdunL4//t7F/lxcB8TOcrF
	DxDIg9rNBhJ4n5f6UUqLHEHNrlq2fp8Qnc4CW8xfx9CtPWs1Wy7/vtlWxrYRd7hgf0PSJfLh6Eq
	bJ80Il6JUKH2WDjTpaeOkvq70z5c5G3HF7kh/NdxVpquS0gZuH9uUlsXr0gC9o3m/rdNgs4SIrV
	znkzrj99AS6j2wpB9PZNF0ItjHx47NwNqw9jFFIxUlmQXB5f5ET9vdrsrWD4Gey/d2M1h6GJn3N
	A6I2YaXo0paM6aHv0MEFZArRrwVWJJoSICaBnY2fz4HyR/mYfOa6wQMWv7dbu/kY7p+B0LxB42v
	gTJ0eAg3NK+qxjudJ63nhEfFHjb3RtQGcY4lIrSj2oVYD9R4w69vIYgNnaQmiCQxov/+z5NOX/3
	IPU3vEWaO+CM2y2YVe98HETmzRP6slA4oE3Df6hBg8Fg==
X-Received: by 2002:a05:690e:804:20b0:67d:c8a9:c5e6 with SMTP id
 956f58d0204a3-680bd5d5f28mr1494129d50.62.1797575804314; Thu, 17 Dec 2026
 22:36:44 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261217113513.568-1-holyting07@gmail.com> <20261217145211.213495-1-holyting07@gmail.com>
 <07521e4c-f627-4f9a-8b94-b0d5f89ad776@163.com>
In-Reply-To: <07521e4c-f627-4f9a-8b94-b0d5f89ad776@163.com>
From: =?UTF-8?B?7J206rK97J6s?= <holyting07@gmail.com>
Date: Fri, 18 Dec 2026 15:36:32 +0900
X-Gm-Features: Aa3M54o8xa0veCuaQXxmUcGNv78US15bHR8YFdFjem-OqsIHMp3fd6w-vbRAD-M
Message-ID: <CAMB6_ZgSiP6gvheyF3f17QMx3whNhSqmmWCCY1-H+xAm=frk=Q@mail.gmail.com>
Subject: Re: [PATCH v2] ntfs: fix bio sector and length for unaligned
 synchronous attribute writes
To: liubaolin <liubaolin12138@163.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, ntfs@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Baolin,

Thanks for the review. Agreed, ntfs_pidx_to_cluster() has no users left
after this patch.

I'd rather drop it in a separate patch, though. This fix is tagged for
stable, and on 7.1.y and 7.2.y the helper is still used in fs/ntfs/mft.c,
so removing it here would break the backport there.

I'll send a follow-up patch on top of this one that removes it, without
a stable tag. If Namjae prefers it folded into a v3 instead, I can do
that.

Thanks,
Kyungjae

2026=EB=85=84 12=EC=9B=94 18=EC=9D=BC (=EA=B8=88) =EC=98=A4=ED=9B=84 1:51, =
liubaolin <liubaolin12138@163.com>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
>
>
> =E5=9C=A8 2026/12/17 22:52, Kyungjae Lee =E5=86=99=E9=81=93:
> > ntfs_inode_attr_pwrite() can write an attribute range synchronously.
> > ntfs_ib_write() uses this for directory index (INDX) blocks when
> > icx->sync_write is set, which ntfs_icx_ib_sync_write() does when
> > ntfs_inode_sync_filename() updates the parent directory entry during
> > inode writeback.  ntfs_inode_attr_pwrite() also forces a synchronous
> > write for attribute inodes whose base inode has no link left.
> >
> > The synchronous path builds the bio from the start of the folio and
> > ignores the offset of the data inside it:
> >
> >   - the VCN is taken from folio->index, and lcn_folio_off is only set
> >     when the cluster is larger than a page, so the bio is aimed at the
> >     cluster holding the start of the folio instead of the one holding
> >     the data;
> >   - the bio length is min(run bytes, folio_size(folio)) while the data
> >     starts at 'offset', so bio_add_folio(bio, folio, length, offset) ca=
n
> >     cover up to 'offset' bytes past the end of the folio.
> >
> > An index block that does not start at a folio boundary (index records
> > smaller than the folio, e.g. 2048-byte records with 4K pages, or the
> > default 4096-byte records with 16K pages) is therefore written to the
> > wrong place on disk, which corrupts the directory index. When the run
> > extends past the folio, the write also reads memory beyond the folio
> > and stores it on disk:
> >
> >    BUG: KASAN: use-after-free in copy_folio_from_iter_atomic+0xa10/0x19=
20
> >    Read of size 2048 at addr ffff8880192b8000 by task kworker/u8:0/13
> >
> > Write the sectors that hold the copied range instead: round the start
> > of the range down and its end up to the volume sector size, derive the
> > VCN and the offset inside the cluster from the byte position of that
> > start, count the clusters from it, limit each bio to the rest of the
> > run and of the range, and start following runs at offset 0 of their
> > first cluster.  The volume sector size is a multiple of the logical
> > block size, so bi_sector and bi_size stay aligned also for writes that
> > do not start on a sector boundary, such as the 1-byte $BITMAP updates.
> > The rest of those sectors is uptodate in the folio, which is either
> > filled completely or read before the copy.
> >
> > The problem was found by code review with an AI assistant and confirmed
> > under QEMU on x86_64 with KASAN and on arm64 with 16K pages.
> >
> > Fixes: af0db57d4293 ("ntfs: update inode operations")
> > Cc: stable@vger.kernel.org
> > Assisted-by: Claude:claude-opus-4-8
> > Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
> > ---
> > v2:
> >   - Round the written range to the volume sector size, so that bi_secto=
r
> >     and bi_size stay aligned to the logical block size when the range
> >     does not start or end on a sector boundary (Sashiko review of v1).
> >   - Write only the sectors holding the range instead of the rest of the
> >     folio.
> > v1: https://lore.kernel.org/all/20261217113513.568-1-holyting07@gmail.c=
om/
> >
> > Tested on ntfs-next 5d353714fb45 with KASAN:
> >   - x86_64, 2048-byte index records: without the patch the directory
> >     index is corrupted after an append and sync; with it all index
> >     blocks stay in place.
> >   - x86_64, loop devices with 512-byte and 4096-byte logical blocks
> >     (mkntfs -s 512 / -s 4096, 4K and 64K clusters): create, append,
> >     rename and unlink in a directory with sync, and an O_TMPFILE file
> >     with large xattrs linked afterwards. Everything matches after a
> >     remount and with ntfsls/ntfscat, and every bio built by the
> >     synchronous path is aligned to the logical block size.
> >   - arm64 with 16K pages, 4K and 64K clusters: the directory index is
> >     no longer corrupted.
> > Builds without warnings with W=3D1. A reproducer has been sent privatel=
y
> > to the maintainers.
> >
> >   fs/ntfs/inode.c | 28 ++++++++++++++++++----------
> >   1 file changed, 18 insertions(+), 10 deletions(-)
> >
> > diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> > index 9ce6d028ebe0..e2618ef8426a 100644
> > --- a/fs/ntfs/inode.c
> > +++ b/fs/ntfs/inode.c
> > @@ -4022,17 +4022,28 @@ static s64 __ntfs_inode_non_resident_attr_pwrit=
e(struct inode *vi,
> >               if (sync) {
> >                       struct ntfs_volume *vol =3D ni->vol;
> >                       s64 lcn, lcn_count;
> > -                     unsigned int lcn_folio_off =3D 0;
> > +                     unsigned long end;
> > +                     unsigned int lcn_folio_off;
> >                       struct bio *bio;
> >                       u64 rl_length =3D 0;
> >                       s64 vcn;
> >                       struct runlist_element *rl;
> >                       int bio_err;
> >
> > +                     /*
> > +                      * The bio must be aligned to the logical block s=
ize.
> > +                      * Write the whole sectors holding the copied ran=
ge; the
> > +                      * rest of them is uptodate in the folio.
> > +                      */
> > +                     end =3D round_up(offset + attr_len, vol->sector_s=
ize);
> > +                     offset =3D round_down(offset, vol->sector_size);
> > +                     lcn_folio_off =3D (folio_pos(folio) + offset) &
> > +                                     vol->cluster_size_mask;
> >                       lcn_count =3D max_t(s64, 1,
> > -                                       ntfs_bytes_to_cluster(vol, attr=
_len +
> > +                                       ntfs_bytes_to_cluster(vol, lcn_=
folio_off +
> > +                                                             end - off=
set +
> >                                                               vol->clus=
ter_size - 1));
> > -                     vcn =3D ntfs_pidx_to_cluster(vol, folio->index);
> > +                     vcn =3D ntfs_bytes_to_cluster(vol, folio_pos(foli=
o) + offset);
>
> Hi Kyungjae,
>     Thanks for the patch.
>     ntfs_pidx_to_cluster() in ntfs.h has no callers left after this
> patch,it can go as well.
>     What do you think? Looking forward to your opinion.
>
> Thanks,
> Baolin.
>
> >
> >                       do {
> >                               down_write(&ni->runlist.lock);
> > @@ -4052,11 +4063,6 @@ static s64 __ntfs_inode_non_resident_attr_pwrite=
(struct inode *vi,
> >                               }
> >                               up_write(&ni->runlist.lock);
> >
> > -                             if (vol->cluster_size_bits > PAGE_SHIFT) =
{
> > -                                     lcn_folio_off =3D folio->index <<=
 PAGE_SHIFT;
> > -                                     lcn_folio_off &=3D vol->cluster_s=
ize_mask;
> > -                             }
> > -
> >                               bio =3D bio_alloc(vol->sb->s_bdev, 1, REQ=
_OP_WRITE,
> >                                               GFP_NOIO);
> >                               bio->bi_iter.bi_sector =3D
> > @@ -4064,8 +4070,10 @@ static s64 __ntfs_inode_non_resident_attr_pwrite=
(struct inode *vi,
> >                                                       lcn_folio_off);
> >
> >                               length =3D min_t(unsigned long,
> > -                                            ntfs_cluster_to_bytes(vol,=
 rl_length),
> > -                                            folio_size(folio));
> > +                                            ntfs_cluster_to_bytes(vol,=
 rl_length) -
> > +                                            lcn_folio_off,
> > +                                            end - offset);
> > +                             lcn_folio_off =3D 0;
> >                               if (!bio_add_folio(bio, folio, length, of=
fset)) {
> >                                       ret =3D -EIO;
> >                                       bio_put(bio);
> >
> > base-commit: 5d353714fb45847a841faf7b95bc21eec347249f
>
