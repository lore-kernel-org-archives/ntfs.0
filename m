Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798060978;
	b=qj52UQ8NgWnhvxVGm/wVBu5iQPuY+jetEdyU8xQFORRFKFxWtRc3kY36TZ1Ptgkx7ZTI
	 qBgzneTXaw0X17zgA+zYqtIJZ/FyK2dQh7f2L67Wpo9bXFvwtMyzrloLUZDrYGi2KLTco
	 H9k5V7BgOmO2HizEEkqMZcrEO2PStuxRICcBgg9jCrrXwILGy4jVVLLVRQEFmROBWtvF+
	 llevDis1SMRfwDMrup6kPw/iVeb17jG4Jr/h15dw9RKkCsg71NdNtYwVIvFt8ISNPPz8Z
	 YCjSU0sZlbfIsyIi95W4MItCdsUa9z/emWNL0Ss+fAXukAGOlzrjwYKHp3NnqViOIXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/i+tADn85+jKKcYZTvgz4Kk/w+GMNST4ApRcpAm7Yis=;
	b=CxdSUzVlnDT0b35bHix17R/0fd7q/8+SjAkTem/BJbLGdBbz9tpLmnlptob4DoZ2lZ+q
	 ru6tjg2xCdsZDXPkS4rsuTd29nCu8B4RY4sEI+drN2Do2dAtoUkkU0YhwIkK3bnEURCuF
	 r6LvKUU64T1PVUUZaw/MtoYOf6K2uVquf+J3z11TN9sMYUbcKGetLRxjHy+WuYqJ5KDNv
	 2qRxlqOpOlF2ODiCKzTFIHw/o93SZJlrFkkEo6+GKyGifZNq8O6XPj/NXwrfxigcaVsZr
	 aYiE7gEBwF8m9mCM3jUtSOpEbh1ynzrSrQxqtdACcYq5G8ZTCXwrGCMriGC+H4qY+dA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lU5QbX3l;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7279C606A31F
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 21:22:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7279C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lU5QbX3l
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-681fc996204so2086256d50.0
        for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 13:22:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798060977; cv=none;
        d=google.com; s=arc-20260327;
        b=Cl4rb48zcmKKX8c32K2KkSse8AuJ7bgIQM3WJ5I8eDpFT6+Gps1SipDxAakNvyFM85
         wNGNnLuxs/jtJXc6Dg7dyEpgWa7xHN6GO7lrGQpZ0dPq5zovnZGzDL2ywhG0UxyDj0m+
         7966xAj6J4Gg4x82QqfmXig4Jr4FvS8XCLeoNjRcy/xam86sZYh8z4F0KvecV69d8ZdE
         sRsLaHafCqz+29AFBeExgd4KswFSIR4OQELxn7oCwPH7O7e7zVUzXKHVQ9aBCYjWvGoW
         Jjc098a0Ksj71/T6xfSBnkhRP2CpuX9T0dfI+LVO1J7h+bZkWlC/LPMSxjskfPnagMDY
         0AbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/i+tADn85+jKKcYZTvgz4Kk/w+GMNST4ApRcpAm7Yis=;
        fh=UzZi8hdlC+/wwDsTHPOuQmoJ0JteVutd3GOYg5nHo2E=;
        b=sA9ks9G1d1pR5oAEl1myBkRcNWgJkjiZSWG+v1KyFbzqk2t8AY1OPlFkAHeKnQM19b
         pbk/v5Vh0STP02MlbFWjg2YP5PwSJLyjmreSY/9gYztKcqul29RR6ry6PiCmOkp17QKq
         hb7j7w1lUfomgCBHrdq0cMv399RXjd+W02RhJHStpD72s0jLTGpCs9Jl4bmTg7VzjN26
         YwGsyErGybBH3Y/u2kgGk6dLRfIYIW6RLWEVoqF+4sAhyhTLJRuO9TtR0GsIh8WY+nCh
         djHEEPb8MsNTPIbIxdCikr9Y4pznibn6l9hUdjV/QkwQ5TakR6bWzu7IlE3D5WrFxIdH
         0lEQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798060977; x=1798665777; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/i+tADn85+jKKcYZTvgz4Kk/w+GMNST4ApRcpAm7Yis=;
        b=lU5QbX3l05JJgtOYRJF/njrmJ+kMGlGDQFVtfVAOa3W9c83H1kJflW2xtxCYtaXUth
         juBpUf0UwX1aW2SKF0JxQFJ2ok0rT8xslwHj8dQ0+JOFKwL89RCMzhxcdCtw1NW618+0
         0dyLZFrepZ2az6Z7mRoddxryf2PxszX5M8bmg9cHn1T4f0M5JnrphJyH1CaYZZrtZ6bD
         PHkJHKA6ljTMDM5Po3f4vmllFNP0yFnaUDdSWZfCAsFszNGNuQhxa2OSinqpnkmjaIzN
         MPeQA7ga3JsvCOtpBMu9w3UYSZXYJX438mgpmSW3a5okDGfIyNgflAxM9gNVRVP21XYT
         n8YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798060977; x=1798665777;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/i+tADn85+jKKcYZTvgz4Kk/w+GMNST4ApRcpAm7Yis=;
        b=VGtJCJbJac3c+532Lp15bgOQD1sbKuJ79vsqdcblmra3WsMV9VvGNmfuLYnivhyH4M
         MZ36bKa3MflMCZHvXkTdKBGe8UAMxlMs1Chh7LbdIG2c2pYIfF+EJo75U3WIUmfCtv7p
         QFOtaf1fs42JQY2AfPdJG9RqL0f5ZtPxw/l+1Swh/QX6XJfJf0GJmbuywWP0Fb2DzA9v
         pl7zz9l3aQ2VNhE03nwSSAiL98/AsJywi+LVqBzbSfg7PPt9hEkEaSN95aWLGj9TXCiW
         5pltXS94+id6ml291iizIIjDpxpSqUbrPV+FUbrQ1r77xlvfF/MUCKQVCsQqI/XoLjH7
         XagA==
X-Forwarded-Encrypted: i=1; AL+hErFG7hWI8xzOH+Ns9gnrfFiiO2R+4Hfj/SBKiADUnzSH5bSKxEEhgpYuO+x0OlOLwuGyVjHl@lists.linux.dev
X-Gm-Message-State: AB4q+uGNNO1AcbknsD5Txnp4eIBZfSBVZgCfQpBW331jGbzyknp0IxqN
	HBqzNqJTvdqlDvh0X3ewLy2F/Q/qZRk4C89tz6lRnishMMGbfAuzda8q/4F0w3wIxafzo6cJWTK
	beNBnAF0OHBEx7kvNUGHW8WISSavBLEs=
X-Gm-Gg: AZFdTZdvW0Pvw/aqSTKn7nObBqMb7dli4BzZRZQW17ZRXcrsEfbeRWXN6FZGzVIpnAE
	DjhUbE3eci9+Z/kSK73I+vhndnySowGVv5yRNSjhskvjKqrEXc6kIrklyQ+R2mEtllESYb1krHF
	cQrfKw0X97GLXZcQ3zJRm1ULiUBUI+Q1K+wOnHz0QdSkbAWiyPI+tb2UdBPPmrYmw+1YWFSDO4E
	dtwa0iH07+YJdTNWEHZXhcuPg2hxk351MvyDfBIX6ZnnEyKJI8ee9Cxcc+lgmtcsu99WMqdaSYQ
	VqFeeK7kPyKAijr1pOsPrlibIqNvOxPEVlAzIunIdcEZ6eFi1FeHf+PWQwAHFwVxFWRfgvuuuTz
	I+VauDjBP0d0Vi5oTIXm54RlnEo+VhuWKq7nzNis1R5MoOAEZExoL7VhInh2rieyiRkk3NLbs4V
	yCEPVs7WsuAJYBtL+DSPKJDZbkx/CGwhSfU6lNXZdTOQ==
X-Received: by 2002:a05:690e:b86:b0:682:18:d135 with SMTP id
 956f58d0204a3-6820eba3a5fmr2333930d50.106.1798060977574; Wed, 23 Dec 2026
 13:22:57 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261223130936.350622-1-holyting07@gmail.com> <2c7c1c07-1930-4182-addc-556976680192@163.com>
In-Reply-To: <2c7c1c07-1930-4182-addc-556976680192@163.com>
From: =?UTF-8?B?7J206rK97J6s?= <holyting07@gmail.com>
Date: Thu, 24 Dec 2026 06:22:46 +0900
X-Gm-Features: Aa3M54ogxC2uAURx-vIKSrVZKNBsetiI5ZjrLV5zVi8dWKEopGuDEKGympOK6Mo
Message-ID: <CAMB6_Zhyu5pHXttpnQPyN1Nm=aQwrM-kGDeq0uhhL-8y86tizw@mail.gmail.com>
Subject: Re: [PATCH v2] ntfs: remove the extents when collapse range frees all clusters
To: liubaolin <liubaolin12138@163.com>
Cc: linkinjeon@kernel.org, hyc.lee@gmail.com, liubaolin@kylinos.cn, 
	ntfs@lists.linux.dev, ernest.borowski.git@proton.me
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Baolin, Ernest,

Thanks for the review and testing.

Thanks,
Kyungjae

2026=EB=85=84 12=EC=9B=94 24=EC=9D=BC (=EB=AA=A9) =EC=98=A4=EC=A0=84 2:33, =
liubaolin <liubaolin12138@163.com>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
>
>
> =E5=9C=A8 2026/12/23 21:09, Kyungjae Lee =E5=86=99=E9=81=93:
> > When FALLOC_FL_COLLAPSE_RANGE removes every cluster of a non-resident
> > attribute, ntfs_non_resident_attr_collapse_range() skips the mapping
> > pairs update because allocated_size is 0, makes the first extent
> > resident with ntfs_attr_make_resident() and frees the collapsed
> > clusters. ntfs_attr_make_resident() converts only that record. If the
> > attribute has more than one extent, the other extent records and their
> > attribute list entries stay, with mapping pairs that still describe
> > the freed clusters. Once those clusters are allocated again, two
> > records claim them, and deleting the file frees them while they are
> > in use.
> >
> > Write the mapping pairs also when no clusters are left, as
> > ntfs_non_resident_attr_shrink() does before it makes an attribute
> > truncated to zero resident. This removes the extent records that are
> > no longer needed.
> >
> > The mapping pairs update stores allocated_size first. If it fails after
> > that, data_size and initialized_size on disk are still the old ones and
> > above allocated_size, and the inode does not load after the next mount.
> > A collapse of part of a file already has this problem. Store the two
> > sizes before the update, as ntfs_non_resident_attr_shrink() does.
> >
> > Once the update has succeeded, no record maps the collapsed clusters.
> > Making the attribute resident is optional then, so do not skip freeing
> > the clusters if the lookup for it fails.
> >
> > The problem was found with an AI assistant using a stress test, and
> > the fix and this changelog were written with the same assistant.
> > Tested under QEMU on x86_64 with KASAN and lockdep.
> >
> > Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> > Cc: stable@vger.kernel.org
> > Suggested-by: Baolin Liu <liubaolin@kylinos.cn>
> > Assisted-by: Claude:claude-opus-5-5
> > Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
> > ---
> >
> > Notes:
> >      v2:
> >       - store data_size and initialized_size before the mapping pairs u=
pdate,
> >         as Baolin Liu suggested;
> >       - free the clusters also if the lookup for making the attribute
> >         resident fails;
> >       - rebased on "ntfs: make the attribute resident under the runlist=
 lock in
> >         collapse range", which changes the same lines.
> >      v1: https://lore.kernel.org/ntfs/20261222111540.3098627-1-holyting=
07@gmail.com/
> >
> >      Applies to ntfs-next at ac9b790b8ed2. v7.4 and older need a backpo=
rt, which
> >      I can send. "ntfs: update the in-memory sizes under the size lock"=
 (v2 2/5)
> >      changes lines in the same function; I can rebase on it.
> >
> >      Allocation failure test: collapse a file with five extents, fail o=
ne slab
> >      allocation per run with fail-nth, remount, and look at the file. F=
iles
> >      that do not load after the remount:
> >
> >                                          v1             v2
> >        whole file                        13 EIO,        0 EIO,
> >                                          4 ENOENT       4 ENOENT
> >                                          (53 runs)      (54 runs)
> >        clusters 100-299                  9 EIO          0 (37 runs each=
)
> >        clusters 400 to the end           12 EIO,        0 EIO,
> >                                          3 ENOENT       3 ENOENT
> >                                                         (48 runs each)
> >
> >      The ENOENT cases are left as they are. ftruncate(fd, 0) of the sam=
e file
> >      without this patch also ends in ENOENT in 4 of 55 runs.
> >
> >      After a failed update of a partial collapse, extents of the same f=
ile can
> >      still overlap on disk, with v1 and with v2. With v2 the file loads=
 and can
> >      be deleted; clusters that no record maps any more then stay alloca=
ted.
> >
> >      Also tested, 4K clusters, KASAN and lockdep:
> >       - the case this patch is for: no clusters mapped by a record but =
free in
> >         $Bitmap, and no clusters shared with another file;
> >       - collapsing a whole file with one and with five extents, a spars=
e file,
> >         clusters 100-299 and clusters 400 to the end of a five-extent f=
ile,
> >         and writing to the emptied file again: sizes and contents as ex=
pected,
> >         offline check clean.
> >
> >   fs/ntfs/attrib.c | 41 ++++++++++++++++++++++++++++++-----------
> >   1 file changed, 30 insertions(+), 11 deletions(-)
> >
> > diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> > index 45c01b1..1de04f0 100644
> > --- a/fs/ntfs/attrib.c
> > +++ b/fs/ntfs/attrib.c
> > @@ -5998,14 +5998,6 @@ int ntfs_non_resident_attr_collapse_range(struct=
 ntfs_inode *ni, s64 start_vcn,
> >                       ni->initialized_size =3D ntfs_cluster_to_bytes(vo=
l, start_vcn);
> >       }
> >
> > -     if (ni->allocated_size > 0) {
> > -             ret =3D ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
> > -             if (ret) {
> > -                     up_write(&ni->runlist.lock);
> > -                     goto out_rl;
> > -             }
> > -     }
> > -
> >       ctx =3D ntfs_attr_get_search_ctx(base_ni, NULL);
> >       if (IS_ERR(ctx)) {
> >               up_write(&ni->runlist.lock);
> > @@ -6021,12 +6013,39 @@ int ntfs_non_resident_attr_collapse_range(struc=
t ntfs_inode *ni, s64 start_vcn,
> >               goto out_ctx;
> >       }
> >
> > +     /*
> > +      * Store the sizes before the mapping pairs update stores
> > +      * allocated_size. If the update fails half way, they must not be
> > +      * above allocated_size, or the inode does not load after a mount=
.
> > +      */
> >       ctx->attr->data.non_resident.data_size =3D cpu_to_le64(ni->data_s=
ize);
> >       ctx->attr->data.non_resident.initialized_size =3D cpu_to_le64(ni-=
>initialized_size);
> > -     if (ni->allocated_size =3D=3D 0)
> > -             ntfs_attr_make_resident(ni, ctx);
> > -     up_write(&ni->runlist.lock);
> >       mark_mft_record_dirty(ctx->ntfs_ino);
> > +     ntfs_attr_put_search_ctx(ctx);
> > +     ctx =3D NULL;
> > +
> > +     /*
> > +      * Do this even if no clusters are left: it removes the other ext=
ents
> > +      * of the attribute, which ntfs_attr_make_resident() below does n=
ot.
> > +      */
> > +     ret =3D ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
> > +     if (ret) {
> > +             up_write(&ni->runlist.lock);
> > +             goto out_rl;
> > +     }
> > +
> > +     /* This is optional, so a failure leaves the attribute non-reside=
nt. */
> > +     if (ni->allocated_size =3D=3D 0) {
> > +             ctx =3D ntfs_attr_get_search_ctx(base_ni, NULL);
> > +             if (IS_ERR(ctx)) {
> > +                     ctx =3D NULL;
> > +             } else if (!ntfs_attr_lookup(ni->type, ni->name, ni->name=
_len,
> > +                                          CASE_SENSITIVE, 0, NULL, 0, =
ctx)) {
> > +                     ntfs_attr_make_resident(ni, ctx);
> > +                     mark_mft_record_dirty(ctx->ntfs_ino);
> > +             }
> > +     }
> > +     up_write(&ni->runlist.lock);
> >
> >       ret =3D ntfs_cluster_free_from_rl(vol, punch_rl);
> >       if (ret)
>
> Hi Kyungjae,
>     Thanks for the patch.
>     Looks good to me. Tested on ac9b790b8ed2 (4 KiB clusters, QEMU)
> against ntfs-next: a whole-file collapse no longer leaves a stale extent
> behind,and 42 whole-file collapses under fail-nth, each followed by a
> remount,all load afterwards.
>
> Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
> Tested-by: Baolin Liu <liubaolin@kylinos.cn>
>
