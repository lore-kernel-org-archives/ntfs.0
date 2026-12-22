Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797950642;
	b=CAq1JUMyIQ6XSbL7fmw51MtvsZlnkd2hSc/8dsKCYbEvFIf1hTp/VRh5kn5RBBytyCF+
	 x21Yv8M49aQba9LLmvrSnzKlUK7RKAONgk9BxsZbGW315oC9tvCyiA+A4zXr/xDXqndoy
	 aV7oWOCvaHkpMnQjHfFSat2tSqokijRGJnM36zR6gVzFiYzAwliyYdpyzsA1nVz4OxPpX
	 VJ//YJGIRKY6dMwGScRAm/88B2gGWJyMM3DuqLK5yePCp+EYAzSyKMJG9+BbzPE9Xq/gY
	 5tvRCFxODGBEmJ7ibCtauhqeFU9VdPCnO+OUEmishKLGMm90rWBrot7YY7+mlC/0m9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0wPukUX9lsbsNZDxjeKMI1t9YweWYtHm8r3xBJNx4UA=;
	b=R9a9KbB8cfHvFSDd7G5H1Xl3LRtSSy4V+YgnzAD8msduMFPPtLM4r+DwzUu3yq1VYOwW
	 aWtHatfUSHijr+wDTO5Uf1EKj81iemjDU2OxkrpN7nruMItvPC2It0/GPH8mehrQSDYMk
	 0EiuiXYtgrmfOzLy+NLZch601wQA6Dw/Qm1F+aM/F/pV2ffv4uBvZKHBMH7ZdQnrviys6
	 n5yjw9HVdAN7snKhLkTJUFUp6oF6+9Jlq4oTdrr2fsrflByJdk+Ah26rfp9lzdSjLPEXp
	 hdyKwQEf4w1QiCBQn5ZVzBULepw6NXYDml83CkwYUCgG/LX0Q0B1ytSPNKgAxWjXZ1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XpJZd+db;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41140606AB83
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 14:44:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41140606AB83
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XpJZd+db
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-68215b119ddso397728d50.1
        for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 06:44:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797950641; cv=none;
        d=google.com; s=arc-20260327;
        b=VDA0UDSdKmfzsc4JtCgkJKGaD1sgDGMa7xYBT4XVdLoXKFzVsDFN6XgpU4H6PnAFYZ
         Rslk9BF1JfJhx1Saw0J4H19HhfPS0IjS3y6dGjL6XeaKDEXLReqTqJ6bOFTHfNWbkvmb
         tsxFI268F8qP5JxcTx0Dh5Gxb94zbCYTvA9141v3992XL8L4No/ceJ05Aqb5g/+99L6q
         mDR0QkZpCFK1Dp+2J0O75vF9qSsNMgt0Cbwa9RQIpdkbS3zae6JClKV+by+uUROB4CGk
         UFBVoxzNsU1Vcy60kZaZBVOX2H/SaZpX2xDtjYOe0QYJ1rhVGsDy//fEIm2DmiamtE+R
         lOtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0wPukUX9lsbsNZDxjeKMI1t9YweWYtHm8r3xBJNx4UA=;
        fh=yoUIsC+EA36wxhN+TovjJQ2PQptpI848vH5nbF0l1E0=;
        b=ZTlALIe50l5/ia4VIqXH8ouQifVfPOE7mZmNnjqdZhW5Jq0nKpKTwwIsZRcaEB1OLh
         X9mZhpHZPC6Z+0pnLIYuDIi8PTbeuWHIyCR3K+oicM1lRtEtRGvEl9fH8X3n/RUesXBz
         kTYsRbpDUPQ4PJmWE51hb2nznb5/JkyDyJ3Selm3fjAhDOJJwJPXbnNZQ/IlXB31+0qT
         Ddu0cY7DLk6wq9QlBuZrqe1II7uYoJplC4jlrdfQA2PAW2GBqoy3aeVVu2+fvX6xFbp4
         YKrTgYVQ2wzQeAx49ukqe6fqtgrn/CLgUIdBjZ5lwqJXU8DkCNAm2PXjAKuW/tUmEz3o
         lZRA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797950641; x=1798555441; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0wPukUX9lsbsNZDxjeKMI1t9YweWYtHm8r3xBJNx4UA=;
        b=XpJZd+dbi18l2Tx9b+RdrmkqMSkw97icQFevP1eU7netvB+G9704qnP9IDhN0aw5YY
         Sji57Y7Rua8am4XEq1nhSWREJ1grnn1FfQmc0K7r02cU5LyVg4Vty95Li5k04DiU53JL
         DS1ciHNmb9YzKEQR2O1lnU62M9T/aIFYz8aS0iSw3IBm+Gmb3jCqmjxGhDM5WQu3BsEx
         WbCzPzcwAyGgxjxScRRS1H8wZfUcKROFG+HLaF0BaaecPXS7pdZerXzSovOEHIVdQWZq
         2Z4PbBus2bPYWgWsgsAJp22jOkgyMj29HLq7U4hB/vVqzE2Ps9Fh5n5P7Ojz+pO9lAYy
         tb5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797950641; x=1798555441;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0wPukUX9lsbsNZDxjeKMI1t9YweWYtHm8r3xBJNx4UA=;
        b=Z1bV0IdE/x6A4g9szBjWbfIhIOFCgKeOINEiOooLd8NY/kP6Qdgey4gbt5tFA0GZiD
         /oDUb/EwuPUqSXf3B4R8iHdNuekSWzAQTteYS+pHoe0P1RgcZ09CkLPu06YKbVhHvvwA
         AgUwEBvzl++2MT97uxSPZISSR+oLjsGjpJuGP1IyfVmzlPSyqSmhbvk+2WoWlgd4US3Y
         ZPzniRQjlQwocR1+6WpEVwf4IUKRrYx9KSCTxbv2jKOQQX4g0uImo5aBoFbGdOpcgbMN
         Es4e/xcYuieLnclQfA/qkKwHvw2Zpxf8yub7KShthXiKhD9jg025brVCaQXEPB7zbKix
         YtRg==
X-Forwarded-Encrypted: i=1; AL+hErHc3z4rT8d/6iiye2EndZxpRwxUXgf7r06VjGi6X47oIrLcqf2gDiEOIRye+AySIaXBVcrc@lists.linux.dev
X-Gm-Message-State: AB4q+uEjGAR0M3TBODpJ6+n+QtpF+CJyoJiOR3+khCJbFfMxixge4gyk
	GUm51zgS/rx88FlXhvj4VFL5NYTluO3VrjMd9xQQ1H0X5JjU77Hp7tlm+1dNJz7rBBpdOVYnvb4
	NthK3k569+FOw7Kz35ec7UsONJm/Qv/s=
X-Gm-Gg: AZFdTZcXpW8wwYFjI2r7RA1X/9LhEt6dQzoDUhvzRqt37jbBjnez2tH2vhrnYvzRSGm
	aoXTDyRssGUXAtBmtBiZgnS5LXE4lQiKbqTKep9qoRV7BJ4EOjIfd+6j65DqhYpyXBockxhSd0Y
	GAf2KFy2V2mr8Ap9XsQoSu/EDLFVQG3eTi5kDT6utF/06wpFWGERy1ClP90ypvrGGYODVo6HvdU
	MxoZsIUmIlxgYrxm6St+SWwcJq1FiJQuHiH2ELH+PyZBa4W+xFTEIeGahPavTnARVeVR3ZS4UlO
	chv8QfzavgUPl3WrbcXlU5vRyaelOWmVIDfRLMFXxicuIJi7I7dXxaoijMuDXztRRMwxfjg2eKU
	2XQ1De9AA5E45wbwqwqD8+ZKsU6SSvfvGo87MSUD3u98frTNNbmqrd4Ka8VMGxXNfMZgazXWIM+
	J3swF0ynLhu+x250Svqt1jUq/3MSPsccDxAnkzu2UdXQ==
X-Received: by 2002:a05:690e:4144:b0:682:d86:1177 with SMTP id
 956f58d0204a3-6820eb5096amr724044d50.68.1797950641073; Tue, 22 Dec 2026
 06:44:01 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261222111540.3098627-1-holyting07@gmail.com> <535fa9aa-d4f8-4ce8-ae16-0bb2af990821@163.com>
In-Reply-To: <535fa9aa-d4f8-4ce8-ae16-0bb2af990821@163.com>
From: =?UTF-8?B?7J206rK97J6s?= <holyting07@gmail.com>
Date: Tue, 22 Dec 2026 23:43:50 +0900
X-Gm-Features: Aa3M54qgKCxU0eTlPYAhXulynPEVXFMijLG-jI5tr3QmUWKVBaLL-tjynX4Qw6U
Message-ID: <CAMB6_ZiP5CCh5dWeehuawcL39CnP0DByDTnKcGTYnvaXFjLUgQ@mail.gmail.com>
Subject: Re: [PATCH] ntfs: remove the extents when collapse range frees all clusters
To: liubaolin <liubaolin12138@163.com>
Cc: linkinjeon@kernel.org, hyc.lee@gmail.com, liubaolin@kylinos.cn, 
	ntfs@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On 2026/12/22 21:53, liubaolin wrote:
> Hi Kyungjae,
>     Thanks for the patch.
>     The fix works: I could reproduce the overwritten data on ntfs-next
> and it is gone with the patch.
>
>     One problem in the error path. The rewrite of the mapping pairs
> stores allocated_size first. If it fails half way, the data and
> initialized sizes are still the old ones, and after the next mount the
> inode does not load:
>
>    Attribute 0x80 of inode 0xfd is corrupt (initialized size 28672,
>    data size 28672, allocated size 0)
>
>     With fail-nth at every allocation of a whole-file collapse, 5 of 42
> cases end like that on ntfs-next with the patch and none without it.
> ntfs_non_resident_attr_shrink() stores the two sizes before it
> rewrites the mapping pairs. Doing the same here, with a search ctx
> before the call above, removes the four EIO cases; one -ENOENT case
> from a failed attribute list write remains.
>
>     What do you think? Looking forward to your opinion.
>
> Thanks,
> Baolin.

Hi Baolin,

Thanks for testing the patch and for finding this. I agree with storing
the two sizes first.

I could reproduce it with fail-nth, and with your change the EIO cases
are gone. The ENOENT case also happens with truncate on ntfs-next, so I
would leave it out of this patch.

I will send a v2 with a Suggested-by for you, if that is fine with you.
It will be on top of "ntfs: make the attribute resident under the
runlist lock in collapse range". Thanks for reviewing that one too.

Thanks,
Kyungjae

2026=EB=85=84 12=EC=9B=94 22=EC=9D=BC (=ED=99=94) =EC=98=A4=ED=9B=84 9:53, =
liubaolin <liubaolin12138@163.com>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
>
>
> =E5=9C=A8 2026/12/22 19:15, Kyungjae Lee =E5=86=99=E9=81=93:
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
> > The problem was found with an AI assistant using a stress test, and
> > the fix and this changelog were written with the same assistant.
> > Tested under QEMU on x86_64 with KASAN and lockdep: with the change,
> > collapsing a whole file with five extents leaves only the first
> > extent, now resident, and no clusters mapped by a record but free in
> > $Bitmap; collapses of part of a file, of a sparse file and of a file
> > with one extent give the same results as before.
> >
> > Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> > Cc: stable@vger.kernel.org
> > Assisted-by: Claude:claude-opus-5-5
> > Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
> > ---
> > Based on ntfs-next 2b1076d09098 (tags/ntfs-for-7.5-rc1); attrib.c is
> > the same at d2faffaa16da. It also applies with offsets to v7.4, v7.3,
> > 7.3.10 and 7.2.15. v7.1 and v7.2 call
> > ntfs_attr_update_mapping_pairs(ni, 0) under the same check; the same
> > change applies there by hand.
> >
> > ext4 and xfs refuse a collapse range that reaches the end of the file.
> > ntfs accepts it, and this patch does not change that.
> >
> > If writing the mapping pairs fails, the function returns before it
> > writes the new data_size, as it already does when only part of the file
> > is collapsed. The clusters then stay allocated.
> >
> > Writing the empty mapping pairs also sets i_dealloc_clusters to 0. If a
> > failed writeback left delalloc clusters in the file, their reservation =
is
> > then lost until unmount, as already happens when part of a file is
> > collapsed. "ntfs: release delalloc reservations of a punched or collaps=
ed
> > range" (v13 22/22) fixes that for both cases.
> >
> > "ntfs: update the in-memory sizes under the size lock" (v13 3/6)
> > changes the same check to use a local copy of allocated_size, which
> > nothing else uses; if it goes in first, the copy goes away with the
> > check. I can rebase on it.
> >
> > Tested on x86_64 with KASAN, lockdep and DEBUG_LIST, 4K clusters:
> >   - collapsing a whole file with five extents: before the change, the
> >     four other extent records stay in the attribute list and map 663
> >     clusters that are free in $Bitmap; with it, the attribute list keep=
s
> >     only the first extent and the offline check finds nothing;
> >   - collapsing a whole single-extent file, clusters 100-299 of a
> >     five-extent file, clusters 400 to the end of another one, and a
> >     whole sparse file: the same sizes and contents as before the
> >     change; writing 300 clusters to the emptied file afterwards reads
> >     back correctly.
> > checkpatch.pl --strict reports only the Assisted-by line.
> > A reproducer will be sent privately to the maintainers.
> >
> >   fs/ntfs/attrib.c | 14 ++++++++------
> >   1 file changed, 8 insertions(+), 6 deletions(-)
> >
> > diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> > index 6ab27cc1dc78..12a08bb9dc59 100644
> > --- a/fs/ntfs/attrib.c
> > +++ b/fs/ntfs/attrib.c
> > @@ -5991,12 +5991,14 @@ int ntfs_non_resident_attr_collapse_range(struc=
t ntfs_inode *ni, s64 start_vcn,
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
> > +     /*
> > +      * Do this even if no clusters are left: it removes the other ext=
ents
> > +      * of the attribute, which ntfs_attr_make_resident() below does n=
ot.
> > +      */
> > +     ret =3D ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
>
> Hi Kyungjae,
>     Thanks for the patch.
>     The fix works: I could reproduce the overwritten data on ntfs-next
> and it is gone with the patch.
>
>     One problem in the error path. The rewrite of the mapping pairs
> stores allocated_size first. If it fails half way, the data and
> initialized sizes are still the old ones, and after the next mount the
> inode does not load:
>
>    Attribute 0x80 of inode 0xfd is corrupt (initialized size 28672,
>    data size 28672, allocated size 0)
>
>     With fail-nth at every allocation of a whole-file collapse, 5 of 42
> cases end like that on ntfs-next with the patch and none without it.
> ntfs_non_resident_attr_shrink() stores the two sizes before it
> rewrites the mapping pairs. Doing the same here, with a search ctx
> before the call above, removes the four EIO cases; one -ENOENT case
> from a failed attribute list write remains.
>
>     What do you think? Looking forward to your opinion.
>
> Thanks,
> Baolin.
>
> > +     if (ret) {
> > +             up_write(&ni->runlist.lock);
> > +             goto out_rl;
> >       }
> >       up_write(&ni->runlist.lock);
> >
> > base-commit: 2b1076d090983d56320f6054f2b6c2141997429a
>
