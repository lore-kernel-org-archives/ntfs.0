Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796336997;
	b=gfZD5MN/68pWiDafZpebW6cng7Ks87SMIf+Qaue8xWPr1eeQDN5iaAq9Nvq28Pe2mp6B
	 BICwCGiCTEo8cdsYrjqFBvWRDGd6YYmuQUTXeoAhwS5BfePoB4qtogbhK+7IyLm8knGrI
	 f5W/yb5DF8B3zBMA+GfomVGvubJNclNegemOlgr8/WsiIFUffKzozYhcgvEyE0hgGHIA5
	 ijRwq0mrQDv/RU4FM5AuKjBzFAMPuujRpgv9P/vpKRo2e/HQx5h5Hd7Bhb4lp0yu036K3
	 2qopL22YvYZJ+5YI/DGPnghG3jsLqajIiv4rTb3nCfvMlQSSh/mmTvWCYkjesWS48Wg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SBSJAUI1e/4yqLAr7BKO87IybMSIAutkjMsHcAt3Dic=;
	b=KowdqZ3lG7KsI5q4Nd8w/iOIUJiU/fgVC05VIhMdV0b4EM8W7h7BuOvcF9FWL4hpE/0j
	 LzDPv96o8YqI2NhA/LTw4JKnvoTBolPOBvkJTOqphDNIogXAYs8DeUuhotaM7xQHtddiD
	 XA5Pjz6679eiCfl2vs1jQm1WRRJZcz9z7RWz1p0pGFPNoQD43xa4O2UtMOlwEzsW7mOBz
	 91NhsrbA1JQ0aTQM6HbWbtuL5C2uWlkijBIXz+OtHGoE6LVk4DfAe3k98hdaErRG0z7gC
	 KOUHJmJ7KEmNZJ1UVDnq1btMwadNNFrHLrAaWyPjTSi+5z0t8t3EUb7DOt9D2WRRueg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jgGEJwNm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3CEC606A330
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 22:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3CEC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jgGEJwNm
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so329978a12.2
        for <ntfs@lists.linux.dev>; Thu, 03 Dec 2026 14:29:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796336994; cv=none;
        d=google.com; s=arc-20260327;
        b=Z20Jt2grK4zAHEVopoxO2tollWpAc/PCINkguCs6qU93cVYq94AYgV+6fX7gKtnplE
         n3Esyul/a4KmVGLa90ZFtpDnFPNO+bR88yOR6/De4wZ+wK7Lwh6M5KzBQivlNP5b/oMm
         NU1sBRFi5EwyX2NcnZOFyzqGDtM2UplIDBjOvROBW4C5dIlaw/9p0gNlJc/k3It1KYSy
         j9mLzFzjrxuS03wo2I/auvRVHTLDBGapEyX8F0CWat6OKnqzoS4C6uxJtfQOPEWh7q1B
         SUhukJ/ZsaL147sIsa4SUumZXR/3vrcG5WiHKi0XqvQ3Zgml/RtR+XVbZm28E1HT/JC0
         LJGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SBSJAUI1e/4yqLAr7BKO87IybMSIAutkjMsHcAt3Dic=;
        fh=pDc9bD2lYBoJymGvdAELselLKQpwmI/c58ByArNayw4=;
        b=W3mHT28z8uRSi6arFK4aJDKGrODmr+3/GdXypYdcXI1sJa24AGlmqlUkOqF4edfaUC
         5VsQ0E88r3RRLnrc/pndg+fWExs0VvlwzirJtLHqDHgjN35kUB6mwYfY97h1D1xxmuW+
         qARO8lTmXpNPI7SVfLcvQPVBWoY1NPMCShY82eGzD+pSHHC61l4ZHOuhZnlX+RY/IpAs
         nmmxLVkBnafgmS6DKAiA9I+/J6G43Ydbgol+srIq7+m4xBQElUORdfPyYp+6lV8At/Iq
         knv/Bse6BiLSwqHFSdC0i4otXE3YfAnoOxwr1AOiEDcdmnIcjHB6W/nO0F5Qp2V0oWH8
         uVbA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796336994; x=1796941794; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SBSJAUI1e/4yqLAr7BKO87IybMSIAutkjMsHcAt3Dic=;
        b=jgGEJwNm9l8x4bvFNwGlxWyywv/NDcOBb0Hf71Pbdl1ifwUJw2Q+o8pwk+vN0IcCdH
         eKoqhcmU3QF4BFL5Jt5jADCOLeXMkugvi7BfevbNfZ6M+X43Ueg+D7H06byii+TRmbAk
         h4sfcYKV0FfcqADmzDowNuYV2QdWVYZUwi8A/5slotfwQd3PHgFwEl+ZKHwAdcLV5QJk
         lwZtFNb9f7FXj7E+xPPDPAzo9ChVHXHuE8XAhx3HIGW/oRfOf/0WChTp/MeW1Jq7q9Dz
         cpZpagi8SBTzGXFcelZ/SZwndJ5T8UgP3DJSTc5Q5SkxqYmuYmSGl0Ytu6+1WJRK/4eF
         VbFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796336994; x=1796941794;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SBSJAUI1e/4yqLAr7BKO87IybMSIAutkjMsHcAt3Dic=;
        b=ukUEpDuczTyT0JSe+D75wXlO+vko7TvhBUOuKaMaJgQUNG1xoCtzBsOG+Bf2cA537H
         zruyPy3c5lVLc/1KWUYYqJKh45DgeIeOoHGHVC5qSaJDpCso10gt9zKJW31VPvZOv71F
         kIqpXJVMugkAvxYPdxg8D6etbV/B/kB/5eYie19/84Ar3oqAozmOqZ9oSPBQzwn8Rj25
         ntBRuQf6jA1rU9eEoBw8pwOy7/Xs2T8nooI/Re3otZPY8RhuAxOFfD5+EoTTdHusE+r1
         mNAMK7Dt1SwU5AL/G8Nj7vnsJbffjn3ciaUiSYyaIu2alM0OXexnbcQ4pfQTa/5fJcyI
         C9YA==
X-Forwarded-Encrypted: i=1; AL+hErG9J6MUAyR+vP773ABrixgmMHVi/R5cizyXgInIb5ZiekgHCOES+9WDErWRjv3gV3d/Dotd@lists.linux.dev
X-Gm-Message-State: APuU4Z+Rvn06q1OOkFKzpt7An3511lp0fyv4mdxmJLZA7zi0cwkBDc8D
	UmgKgh0Z9h2rJNSbNrl4YuY31L/21ZndFtdWY9CgDBC1WwNtSpCj4z9AQ7UBo0HnoFPr7NFVI1+
	PAEGycYqUT4OAAML7eJRvsOnyqiWlqng=
X-Gm-Gg: AZFdTZcsDg+2jU6hwWZMgfJnekZx/cUExOKY3O4kET9iT/+lmLrX4sYRrv0E8VxgWs+
	YiGYEOpZqtIztjrIsoSridB0Sm04ABFcQWUUq0njyG0xHbqd/yifIeV9F9DGxK7JbZvGhPmYMh3
	iY0Nq/o1UWCmhkUb42e3de9Fg0uvActpUcIZBBR9wrueMIiJq0pNbDs1qT7A1UXbdKdNaq84//f
	b50AsJYpNEx8OmReK4owoyqoKybwS53RFOdcgY+QlASK0i0IwM6qHmst2Ejtl1yJflcIs4qb89z
	ti1u8BQoDyx8+h3A+SOnvw581pWl1Rc9Y3RMwH6OBWZR2yPja+SUpXh0desyTOnAhkDyiBrPFAl
	pVF7nKWWbS21i2HkpRDYviiXeMiYfRO38y1flJ9tPOMqD+SMQpn1V+7x05hSl61bB0VdKytoVsY
	7/fjl1hQzybiUNfig=
X-Received: by 2002:a05:6402:1941:b0:6bc:6bba:1e5b with SMTP id
 4fb4d7f45d1cf-6bcc0d6badfmr142019a12.17.1796336994124; Thu, 03 Dec 2026
 14:29:54 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-7-koray.fra@gmail.com>
 <CAOQ4uxj-fy+Js_03YGQdpgb=nje6K583wZC_wRgrEbwShPqEAA@mail.gmail.com> <DNBFX0TWI3EJ.11K0JQ9YMMN1T@gmail.com>
In-Reply-To: <DNBFX0TWI3EJ.11K0JQ9YMMN1T@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 23:29:43 +0100
X-Gm-Features: Aa3M54pbxisTPwmpy2035Buz2I7JAmJXU132WkIiYWZ2ql5VAedUmq8KzvgdZfs
Message-ID: <CAOQ4uxgRSEoRD97_KY2X0aoYRwnzE9r7xbr4b7TaodAnEQVbsQ@mail.gmail.com>
Subject: Re: [PATCH v4 6/7] ntfs: support the fileattr API masks in ntfs_fileattr_get/set()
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

On Thu, Dec 3, 2026 at 11:11=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Thu Dec 3, 2026 at 5:55 PM CET, Amir Goldstein wrote:
> > On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com=
> wrote:
> >>
> >> Add support for the new fileattr API with masks in ntfs_fileattr_get()
> >> and ntfs_fileattr_set().
> >>
> >> To check for unsupported xflags, add fileattr_has_invalid_fsx_masks()
> >> helper and use it in place of the previous checks in ntfs_fileattr_set=
().
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  fs/ntfs/file.c           | 72 +++++++++++++++++++++++----------------=
-
> >>  include/linux/fileattr.h | 31 +++++++++++++++++
> >>  2 files changed, 72 insertions(+), 31 deletions(-)
> >>
> >> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> >> index ca088e7d636b..44c025c7280a 100644
> >> --- a/fs/ntfs/file.c
> >> +++ b/fs/ntfs/file.c
> >> @@ -150,6 +150,11 @@ int ntfs_file_release(struct inode *vi, struct fi=
le *filp)
> >>         return 0;
> >>  }
> >>
> >> +#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
> >> +                       FS_XFLAG_CASEFOLD)
> >> +#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
> >> +                       FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)
> >
> > I think you may have misunderstood or missed my comments about introduc=
ing those
> > in the prep patch, or maybe I missed your answer, so I will repeat it h=
ere.
> > Include the above and below in the prep patch...
>
> Ah, yeah, completely forgot about that.
>
> > #define NTFS_XFLAGS (NTFS_RO_XFLAGS | NTFS_RW_XFLAGS)
> >
> >> +
> >>  /*
> >>   * ntfs_fileattr_get - inode_operations::fileattr_get
> >>   * @dentry: dentry to report the flags of
> >> @@ -180,6 +185,9 @@ int ntfs_fileattr_get(struct dentry *dentry, struc=
t file_kattr *fa)
> >>                 xflags |=3D FS_XFLAG_CASEFOLD;
> >>
> >>         fileattr_fill_xflags(fa, xflags);
> >> +       fa->fsx_xflags_ro_mask =3D NTFS_RO_XFLAGS;
> >> +       fa->fsx_xflags_rw_mask =3D NTFS_RW_XFLAGS;
> >> +       fa->has_masks =3D true;
> >>         return 0;
> >>  }
> >>
> >> @@ -207,65 +215,67 @@ int ntfs_fileattr_set(const struct mnt_idmap *id=
map, struct dentry *dentry,
> >>  {
> >>         struct inode *vi =3D d_inode(dentry);
> >>         struct ntfs_inode *ni =3D NTFS_I(vi);
> >> -       u32 allowed =3D FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | FS_XFLA=
G_NODUMP |
> >> -                     FS_XFLAG_NOATIME;
> >> -       u32 readonly =3D 0;
> >> -       u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
> >> -       unsigned int new_fl =3D 0;
> >> -       bool forced_immutable;
> >> +       u32 linuxflags =3D ni->linuxflags;
> >> +       u32 rw_user_mask =3D fa->fsx_xflags_rw_mask;
> >> +       unsigned int new_fl =3D 0, mask_fl =3D 0;
> >> +       unsigned int new_linuxflags =3D 0, mask_linuxflags =3D 0;
> >> +       bool forced_immutable =3D false;
> >>         int err;
> >>
> >>         err =3D ntfs_emergency_state(ni->vol);
> >>         if (err)
> >>                 return err;
> >>
> >> -       if (fa->fsx_extsize || fa->fsx_cowextsize || fa->fsx_projid)
> >> -               return -EOPNOTSUPP;
> >> -
> >> -       /* chattr passes the unchanged read-only flags back to us too.=
 */
> >> -       if (NInoCompressed(ni) || NInoWofCompressed(ni))
> >> -               readonly |=3D FS_XFLAG_COMPR;
> >> -       if (NInoEncrypted(ni))
> >> -               readonly |=3D FS_XFLAG_ENCRYPT;
> >> -       if ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_E=
NCRYPT))
> >> +       if (fileattr_has_invalid_fsx_masks(fa, NTFS_RW_XFLAGS, NTFS_RO=
_XFLAGS))
> >
> > If has INVAL flag return EOPNOPSUPP? do you read how weird that sounds?
>
> Personally I find it fine lmao, but I can see what you mean.
>
> > Why not has_unsupported_?
>
> I did it with has_unsupported_ originally, but
> fileattr_has_unsupported_fsx_masks() is a bit too long and I'd have had

Yes it's a mouthful. If you prefer shorter something like:

  if (!fileattr_check_fsx_{flags,masks}

Is also fine IMO.

Thanks,
Amir.
