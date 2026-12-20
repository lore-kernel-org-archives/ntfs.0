Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797777823;
	b=ZS3xVZ/cCPKz1B7M5udbAfpRH4kdIF/H4IQQ0K0vNFH/5AP19dzsYemDajgLvq7ugJ4r
	 Hbn/gNp6vYmmKTXC/37sLS6bf4yc43IsHKd7lUhd4WUxSERNe638LSLXpEOUc9PubPQKJ
	 Gn4T0t4tSSPgWI9bfqxeL7mzqWGOW61XfY87EP613iMP6q/kzhkXX1NCFnpXbsLSywpaI
	 ucPo8BaIvbnHtVcsRt9mK1HQADWvNUFEjngpCPEmgVUrTcr1jsM5Z+o1Kg4ty6s6R9UcD
	 A3VAefoDO04P+HU0i3UkryG1rhnisUzyiNscnx8PTKoIJifaClCaEgV74gLr/JekJWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fB5xq5H5lCvjH7YYklo8Pl3eaBJP/pdcYRPvdhKRIm8=;
	b=MCqrY9KjFyZMMGCM8b/2DDdhibWh0W79cuwXG+zi1qAxVewxuASVOtKCbgIMsT0F93uR
	 AdeE55Pf7wfJSJuws8Mw5brdUpnhGokiO6+7uX/CQ0Et3633sapEgOwvCw3VtZF6Zjb6k
	 oa18nksvsWb4ZCWrUL1Kr5IKPzluoIkSpCle6jCsR85E+jazG7vjjzitDo0cb/b6UW2nx
	 y/N1RITjeLGz73BuTS7VSKHNX5y1kmnATeC314IKzlEnwVDTYx9HwbZFtECWlBOCYQpV8
	 QFcfHQ8Uktm64QM2O318M4aCdyn2heMO9nGemrlCR41bxY+0N5S408kzFOgtoAuNyVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="g6Q/LN43";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A440606A325
	for <ntfs@lists.linux.dev>; Sun, 20 Dec 2026 14:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A440606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g6Q/LN43
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b6fc6923f7so27857057b3.3
        for <ntfs@lists.linux.dev>; Sun, 20 Dec 2026 06:43:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797777822; cv=none;
        d=google.com; s=arc-20260327;
        b=dP+3PNB50856bqzElvcjlsfxrBm1EjWHPJi+8jHFkChbz8cUNRUTHlqNaSwThSMOTk
         R+JB+3vdpJjePrFvxEah+dqDsU0kxSKCsSkmGtHf96x4cGtdfTxtSU+EmXexfDXE2w50
         lNX3nO3WmEKHOHnsFPtT0d6sVuwKi6c+TvlNkc0XpkbhJowGZqjqkUHaLBuCelswtkH/
         HGCkN13QVvdzUQ/nVC/oVrIzUP85wu9e4FIur2Tw3Zw4SQvGtihPLQymu9SFP9bIu4Hq
         O/41uHDHR66SYoIZ0JCQ/WyQ2Rap27stZwjery2CzkkrWNrZrwvmZHrEAFNgPRFjUDjH
         R2Ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fB5xq5H5lCvjH7YYklo8Pl3eaBJP/pdcYRPvdhKRIm8=;
        fh=QeBYZeKi9J2JJQ4sIiU4mXOM/E1PUb/EV7ujTltO2Vo=;
        b=ODWVoaKOTJt2mStbpdUfAenyUAug+hndePoUO+MafhTf+ieRWd5fE62sFbsMuGzfFU
         /5XIHx3JvMEuXtdnzyVoG/Cd3jOmPKBdXhv2WfQyb2CHDLzZ/N7j43833yAq9ODJfO9s
         rt0yY5JUEKPSzL18jc3ApRoaeD7AklwDljJP7w1EsD+5E/mwfyzopjQsNV0oqbn6Owno
         w/X6h7WFEoac3kmyXFYBWcrNSHCTqX21K3e+gwutOi8Naz4rkGU2bzAJu2sXO7duj3ex
         mTzGLv22l+tMU+vY/LJQGl82ymw69dD01Nk13F5hLX1CG0/TcrTIt3Tm03BO5OE8JEMw
         Vo4Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797777822; x=1798382622; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fB5xq5H5lCvjH7YYklo8Pl3eaBJP/pdcYRPvdhKRIm8=;
        b=g6Q/LN43QTIgJGtEw2y7yo0NAZQamfahra0uBn/9RdVrsjT6lyn0fWoHr5X2p+7uAf
         JAg60Saz11aUnpGqi1b7LhJ3voCKkdarNvvA6Szk7wyM3G2b/31/tTCDZtnBcnl/IJEN
         ZfFVf/IJ8DOgulucA5b8ix9DFtRpsaGqxxZ6JVRcqx+yAlqofWWONCI60bxirZXMQIxN
         yiNs+YZaDUu2DCMXjRlMES3Tn3zHV+5hcGLmKrWS6nGF3ZXvPadD1XTCo/VrU2sN1rz9
         +wxbZlM5QH5fML5hFm+YFcz0om2GS3zTYa7gNYGuGRHErjcEnwrSn0AlNhqFygPkaVLi
         XiMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777822; x=1798382622;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fB5xq5H5lCvjH7YYklo8Pl3eaBJP/pdcYRPvdhKRIm8=;
        b=sY9+vV9JCMq0KYCPdknWpb//5yNDixe0tqxnMQV8uChIiSFRUxowBQNMmwlqcPAf4d
         4e366k2ur7k/sISy026Kej4N3I2r5PbGzuHPl62Qpal/Hj/v1Q6BkHtvmL/yVus6JFft
         /nwR1SlrBvL3DrHaG+wluP/s0x7/V619ezZtK2sXhZimsv0Ty/7yVl1cC2SIuuzN2ftc
         MmGHTWr3wbLvEOxcYoyT+39dwh+po3Te1CB5RORn7bLpPLWsUeACkzHpbcjz7AAvW3mj
         /YEl3GctW4t9g0bhOrpcVa6oDHuW3MfdTMx0JmlA+6t7doxVtuxLz9xcc8qsoDBEQ+hU
         GuZw==
X-Forwarded-Encrypted: i=1; AL+hErHrSoNCBiUTeNnM/M4oZR3aM6FKP1gpp3uwhfCVDXhacYSE/XK6n4CQOM2dFIripd0AZuNy@lists.linux.dev
X-Gm-Message-State: AB4q+uHaav3AU4bPgTORRuxZZueQCZsvPl2SN1jaEgTCqMkuf//0IisQ
	wuOw+MmT3A2FbtQNDeyd5UA09FkE5m89RUDXL/YKrrtp7VwbvmPDePdzXPXKOoUdBUSsJhP3/dw
	II561ULtK5282W5lJ3gR1aIZ2Q5lAgtqEbIF4LAQ=
X-Gm-Gg: AZFdTZc72pLyzVS8Z8sr+u/5mWU3L4Ac8u5BdiewGoq42dx9pepxdRDbNl99D4xF3lH
	J1LpfIDJZnzld5rPqMzukaN73BNWBuLnJPq6cYI6yrqu4WBbdwrmVGee6b59JfgaRbon3AtSEyj
	lWx2o9X4H8xW7eM78JTYiBOTogJJdgkIEebHk9218pAtQ5Jlm3zdXkvaxdS44qcpZGs0y9Cii+l
	8Eip6wnH/7s8fuQ6YrP0U9ZVjwL7itDZFxdPzGsf65UM+d5IhcnN2YicSfTDGgKurARnkF3gHUS
	75TOfF3zoEtmxkwsR9CBQkiTXYu0yW9PeC02Xqo0isiNCuA/db4GLjpPRKbZShvLei7IHfBo4i1
	NyUrhrqkr3vngOha7pCRbKaATaUotyiKsyeefncnjJckDhtZ5YKHKLjwNamvRBH6w3w5arjxL7T
	d8LMmvOdC4MiRye8SnkYd39e74kl5iSTX+NUemBN6uaQ==
X-Received: by 2002:a05:690e:13c9:b0:681:efa8:ff6 with SMTP id
 956f58d0204a3-681efa81292mr453821d50.83.1797777821995; Sun, 20 Dec 2026
 06:43:41 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261220024716.399508-1-holyting07@gmail.com> <41ff2aed-51bb-440a-ba6c-e32ea5a9f1d1@163.com>
In-Reply-To: <41ff2aed-51bb-440a-ba6c-e32ea5a9f1d1@163.com>
From: =?UTF-8?B?7J206rK97J6s?= <holyting07@gmail.com>
Date: Sun, 20 Dec 2026 23:43:30 +0900
X-Gm-Features: Aa3M54qZLvtqRrJO4db1dKaxABBEXmAY5ZGdWkAGpZUFVvZ37MSfcHYFgjv-zgc
Message-ID: <CAMB6_Zhm8AwxKKpT2CfEusXhnDi0rV567miBxF2Mufixqq2uAQ@mail.gmail.com>
Subject: Re: [PATCH] ntfs: do not write a compression block past its allocated clusters
To: liubaolin <liubaolin12138@163.com>
Cc: linkinjeon@kernel.org, hyc.lee@gmail.com, ernest.borowski.git@proton.me, 
	liubaolin@kylinos.cn, ntfs@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Baolin,

Thanks for the pointer. I missed Ernest's series. I had checked
ntfs-next, but not the patches pending on the list. Please drop mine
in favour of his.

Thanks,
Kyungjae

2026=EB=85=84 12=EC=9B=94 20=EC=9D=BC (=EC=9D=BC) =EC=98=A4=ED=9B=84 11:20,=
 liubaolin <liubaolin12138@163.com>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
>
>
> =E5=9C=A8 2026/12/20 10:47, Kyungjae Lee =E5=86=99=E9=81=93:
> > ntfs_write_cb() allocates the clusters for a compression block with
> > ntfs_cluster_alloc(..., is_contig =3D true, ...) and then writes the wh=
ole
> > block in one bio starting at the first cluster it got, without looking
> > at the length of that run.  A contiguous request can come back shorter
> > than asked: within a bitmap page the allocator ends the run at the firs=
t
> > cluster in use, and ntfs_attr_map_cluster() and ntfs_attrlist_repack()
> > handle that.  ntfs_write_cb() does not, so the rest of the block is
> > written over the clusters that follow the run, which are in use by
> > other files or by metadata.  The run is normally short because the next
> > cluster is allocated, so this happens when free space is fragmented.
> >
> > The overwritten clusters can hold other users' file data, directory
> > index blocks or $MFT records.
> >
> > When the run is short, ask again for the rest, and write each run with
> > its own bio, so the block lands only on the clusters allocated for it.
> > Asking for a non-contiguous allocation instead is not enough: on a
> > volume whose free space is in one-cluster pieces it fails with -ENOSPC
> > although enough clusters are free.
> >
> > The problem was found by code review with an AI assistant and confirmed
> > under QEMU on x86_64 on v7.4-rc7 and on ntfs-next.
> >
> > Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> > Cc: stable@vger.kernel.org
> > Assisted-by: Claude:claude-opus-4-8
> > Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
> > ---
> >   fs/ntfs/compress.c | 80 +++++++++++++++++++++++++++++++--------------=
-
> >   1 file changed, 55 insertions(+), 25 deletions(-)
> >
> > diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
> > index 688d132..5b06e19 100644
> > --- a/fs/ntfs/compress.c
> > +++ b/fs/ntfs/compress.c
> > @@ -1356,9 +1356,10 @@ static int ntfs_write_cb(struct ntfs_inode *ni, =
loff_t pos, struct page **pages,
> >       static char twozeroes[] =3D {0x02, 0xb0, 0x00, 0x00, 0x00};
> >       /* more compressed zeroes, to be followed by some count */
> >       static char morezeroes[] =3D {0x03, 0xb0, 0x02, 0x00};
> > -     s64 bio_lcn, bio_pos;
> > -     struct runlist_element *rlc, *rl;
> > -     int i, err;
> > +     struct runlist_element *rlc, *rl, *run, *piece;
> > +     int i, err, nr_runs;
> > +     s64 got;
> > +     u32 done;
> >       u32 cb_clusters =3D ni->itype.compressed.block_clusters;
> >       size_t new_rl_count;
> >       struct bio *bio =3D NULL;
> > @@ -1431,34 +1432,63 @@ static int ntfs_write_cb(struct ntfs_inode *ni,=
 loff_t pos, struct page **pages,
> >
> >       new_length =3D ntfs_bytes_to_cluster(vol, round_up(bio_size, vol-=
>cluster_size));
> >
> > -     rlc =3D ntfs_cluster_alloc(vol, new_vcn, new_length, -1, DATA_ZON=
E,
> > -                     false, true, true);
> > -     if (IS_ERR(rlc)) {
> > -             err =3D PTR_ERR(rlc);
> > +     /*
> > +      * A contiguous request comes back shorter when the next cluster =
is in
> > +      * use.  Ask again for the rest, and write each run on its own, n=
ever
> > +      * past the clusters allocated here.
> > +      */
> > +     rlc =3D kvcalloc(new_length + 1, sizeof(*rlc), GFP_NOFS);
> > +     if (!rlc) {
> > +             err =3D -ENOMEM;
> >               goto out;
> >       }
> > -
> > -     bio_lcn =3D rlc->lcn;
> > -     bio_pos =3D ntfs_cluster_to_bytes(vol, bio_lcn);
> > -     bio =3D bio_alloc(vol->sb->s_bdev, DIV_ROUND_UP(bio_size, PAGE_SI=
ZE),
> > -                     REQ_OP_WRITE, GFP_NOIO);
> > -     bio->bi_iter.bi_sector =3D ntfs_bytes_to_bio_sector(bio_pos);
> > -
> > -     for (i =3D 0; bio_size; i++) {
> > -             unsigned int len =3D min_t(unsigned int, bio_size, PAGE_S=
IZE);
> > -
> > -             if (bio_add_page(bio, ws->pages[i], len, 0) !=3D len) {
> > -                     err =3D -EIO;
> > -                     bio_put(bio);
> > +     rlc[0].vcn =3D new_vcn;
> > +     rlc[0].lcn =3D LCN_RL_NOT_MAPPED;
> > +     for (got =3D 0, nr_runs =3D 0; got < new_length; ) {
> > +             piece =3D ntfs_cluster_alloc(vol, new_vcn + got, new_leng=
th - got,
> > +                                        -1, DATA_ZONE, false, true, tr=
ue);
> > +             if (IS_ERR(piece)) {
> > +                     err =3D PTR_ERR(piece);
> >                       goto free_rlc;
> >               }
> > -             bio_size -=3D len;
> > +             for (run =3D piece; run->length && got < new_length; run+=
+) {
> > +                     rlc[nr_runs++] =3D *run;
> > +                     got +=3D run->length;
> > +             }
> > +             kvfree(piece);
> > +             rlc[nr_runs].vcn =3D new_vcn + got;
> > +             rlc[nr_runs].lcn =3D LCN_RL_NOT_MAPPED;
> > +             rlc[nr_runs].length =3D 0;
> >       }
> >
> > -     err =3D submit_bio_wait(bio);
> > -     bio_put(bio);
> > -     if (err)
> > -             goto free_rlc;
> > +     for (run =3D rlc, done =3D 0; done < (u32)bio_size; run++) {
> > +             u32 run_end =3D min_t(u32, bio_size,
> > +                                 done + ntfs_cluster_to_bytes(vol, run=
->length));
> > +
> > +             bio =3D bio_alloc(vol->sb->s_bdev,
> > +                             DIV_ROUND_UP(run_end - done, PAGE_SIZE) +=
 1,
> > +                             REQ_OP_WRITE, GFP_NOIO);
> > +             bio->bi_iter.bi_sector =3D
> > +                     ntfs_bytes_to_bio_sector(ntfs_cluster_to_bytes(vo=
l, run->lcn));
> > +             for (i =3D done; i < run_end; ) {
> > +                     unsigned int pofs =3D offset_in_page(i);
> > +                     unsigned int len =3D min_t(unsigned int, PAGE_SIZ=
E - pofs,
> > +                                              run_end - i);
> > +
> > +                     if (bio_add_page(bio, ws->pages[i >> PAGE_SHIFT],=
 len,
> > +                                      pofs) !=3D len) {
> > +                             err =3D -EIO;
> > +                             bio_put(bio);
> > +                             goto free_rlc;
> > +                     }
> > +                     i +=3D len;
> > +             }
> > +             err =3D submit_bio_wait(bio);
> > +             bio_put(bio);
> > +             if (err)
> > +                     goto free_rlc;
> > +             done =3D run_end;
> > +     }
> >
> >       /* Do not discard the old compression block until the new one is =
safe. */
> >       err =3D ntfs_non_resident_attr_punch_hole(ni, new_vcn, cb_cluster=
s);
> >
> > base-commit: 2b1076d090983d56320f6054f2b6c2141997429a
>
>
> Hi Kyungjae,
>     Thanks for the patch.
>     But there is a fix for this on the list already: 1/8 of Ernest's
> "ntfs: compressed write fixes" series, "ntfs: allocate and write a
> compression block run by run", first sent on December 10 and now at
> v4:
> https://lore.kernel.org/ntfs/20261215-b4-ntfs-compress-fix-v4-0-e1a889d07=
151@proton.me/
>
>     It does the same thing, asking for the rest of the block and writing
> one bio per run.  The difference is on the write side: yours waits
> for every run, his submits them all under a plug and waits once, so
> it also covers sashiko's point about the latency of up to sixteen
> synchronous writes per block.  I have reviewed and tested that one.
>
>     Both patches change the same lines, so only one of them can go in,
> and his applies on its own to today's ntfs-next.  I would drop this
> one in favour of that, unless Namjae prefers the simpler one here.
>
>     What do you think?  Looking forward to your opinion.
>
> Thanks,
> Baolin.
>
