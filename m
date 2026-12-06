Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796565896;
	b=uJF4Naq2Hh4WGIG6NDWnVo/y/rHYCrk76hT8qLFWDC1dWJrCgiXfJp90xkvvIvZ5aaRC
	 v0u40xUeKnM63FHEXa4Q90ysKKt+T9BO10xZxJYgfX/WVremuH0wHyDU7lbA6iShXhCAO
	 g0JNsm9np3B2Wyd4TbBVtjEJD7gvLT01VH5C+tVLUdv8ZGXuYzGxtCzBTDhwBGAG/Dfws
	 zempin4k6rcxMSIwPxP/KtJgVhBnd4/qug7PjfCd/yb/QoUYbUEZL0YJfCjabRGHZhX07
	 YnWnFYlDapYBb6c0dDWOq76BTicnZ+g2XyoPPQizQTBe2ziuDMoNt+T3dGU222EL9jw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6lddqum8mJ1DtxXel1YzoZJvHoQxBIEecgsrlsP8AB4=;
	b=I4sjEpKl4W2PLnaCtR5ZYbN8Fb+TeD/LsRCYnPU5DbK9KdivUS1Ug7FXUQExEJLAS3rC
	 mA8FeMcCA5ykMAXKdUgrgTIWoLKwi+59QFzY5ts9/1abA0d4CVgIc0Wpz8Kk+zhf7NISK
	 I+C5Iyxrv2Koxm6y4hul97+8OUeWE9wznJs5tgEaXQs5+CqqrAyLbwB5OawHvkj5jyZ8c
	 zE8WIcMsJY8l+6doucPPJftDCYqno0sxP5CPrT0S7JaiH7zlXGVeg6VzMr/OruK2LruVu
	 g/XklIE6KjizpeOzlOxDyOFbfLOJShejnPSsu9VDTbKUEFpLYWMg0H2sMpA8GOj48RQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qty0h+6x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 115A0606A334
	for <ntfs@lists.linux.dev>; Sun,  6 Dec 2026 14:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 115A0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qty0h+6x
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so3506484a12.1
        for <ntfs@lists.linux.dev>; Sun, 06 Dec 2026 06:04:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796565893; cv=none;
        d=google.com; s=arc-20260327;
        b=bZJ20dS1O+UfgazJTvr6FF7St6qmLQ917UuEGfwIyUtQA/9OXou4POajo17bhae1bL
         NW7drI+TA5kKWPszL3Et71oIUTgiBr2EsAsvHgynnnA0HOJsufc+vGFkncdAfcWuwvwY
         G+UG5U+TxiuOIgcqsC4xM08bGhUb/GxvddU3MYsuJBJMidPdUCOk1PAncJLXps6jJXDL
         9g9oLMX47W6JxGAfMGgh11tOJsZTe4YU6B3Pngno747D1vDPdtWeuQTzkmGLxXBBhgWE
         yuZVoffnSrM8STRHo7+BrluNiYxIKSqvChGvi5QRxht5blWwmQj6PSQVEodNCXeUG0qA
         AHwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6lddqum8mJ1DtxXel1YzoZJvHoQxBIEecgsrlsP8AB4=;
        fh=zSq6KQSLlz1XKa9AE0OU1Z2XPt36cGtjSNJjHJhnNc0=;
        b=HK98JRmHlSKfQRVPhtjDu47qLnmvGvTYC0uA7xYMhiwtzjDlnDh54PXzwwXqK3XrVk
         35gQ0ByFrPoDBf+OY9slKSoa9hsDbS6eJU+Ibf1ylC4bcHdowV08Ggvq2jKELi5GsJO1
         M/kGnJDtWiatLJn3rucxguw6TjMHxovI1PKMS/dC++3HbvOfcxJ8InGBQf4KCdIKznTb
         KIn58Ywy2kyHr40suwwDsRtAln0obvQzB1+DNXh/tSy9X5Z+6fPFLDaEVPwAAfNVEatF
         MJaCSAG1+uaZU1Ygn7AgbJxYc4nAtzgp/xKJmN7vDfifCPdybOZmepgzd059MycE/G0P
         G7sA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796565893; x=1797170693; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6lddqum8mJ1DtxXel1YzoZJvHoQxBIEecgsrlsP8AB4=;
        b=Qty0h+6xIbyfBoVS7FZ5C7CKXlEVxCqiTc3xFJg9wQEi30UYCj4MNnlzcJSXRXb1Ux
         MuyPKLsbyiMBSj76F6pyGi5Igv91BJyYRZJwj/iNFDL1YE9copLoulUcP5ysYaFM5akG
         NIC2KtXo0EGi+NSrTGHgcr4EVeRCpxcVYnCBXbymytIoL6VDogpG8VM1wsC06q7A3Kun
         2svpGYVuF8o7kee0t+y2h3/OoHidbm2os5MScLjGCpu+MpVg4CfkpNGKcNa2tBAMfGwF
         QGAA3AgNcWgK3B2idaXWtLaDGfOP1tRhv/3JS6W4z2lSwmau9paF6ZJsYooPdUER8m6Q
         oMIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565893; x=1797170693;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6lddqum8mJ1DtxXel1YzoZJvHoQxBIEecgsrlsP8AB4=;
        b=U7/bGLXQPfzpMhg577lR5xN0Yei1nASwKT4lXS0lSj5iLE9wM2JnhN8kODvl1Qzu0t
         u7iwXd04wlRgdJuBYWNuxq1FqZ+K7/ZcavH1tS3thGX8kbw8Pi5SUfqJZqsvmzPyaB9u
         9w0BC8RFWvht6KJ3F0CBAWY1PZmFJ+hwwBl58IRbG8BsOzDY/3VxQI66jMy9NqRTlRUx
         4zDy5cRTOoPEOXJekhqApSpIQY53IwNW5schubnk4zbv/GKYFVEE+aOomeEci3fy6gEH
         4Gqac9TcxslK0IsglVP1PtksSHC+bafM6XXcvyrGUv9X+ewCpm+5P2AlNoBEKUzfbLzg
         FaQg==
X-Forwarded-Encrypted: i=1; AL+hErGbwTlbAD8wShGk+8lVGtwtui2FUws4cLO4dBoiOOMW1w3Ria6bGZVA1liRSMlgW5UtUSZr@lists.linux.dev
X-Gm-Message-State: AB4q+uHUVQzUK3kP6gA5bkVudCAx3xK+7wQWyEVfilQwBhpT+iAEsqFJ
	BvcCoEpXcnOlADtvcUHD/KerL5YMD4oq+2g+Pq6krNyaBAzV82MZb7+lvLrVFBgPZCm1t76DO5t
	VYQCylCs3g2Zr313WR1bbdK7/8KkfROc=
X-Gm-Gg: AZFdTZe3TZSNhmQkCiUjyduVU/RuqJ9/IbM4N2yuDY9i22wc8KKA99ipOJ5MgjUy+9U
	ziCXRWDEDTrci5A4sFqVqDHMVIoVn0+XzdehGj2ogjwcu4Y8JBRHyxNHkCGzrQWtwIo0OWSxAbR
	nSIyOdTG0845rAWRmugRU/HLQ3ObR4PqcpEznOQfyDcPIndSaNPEDvl84dgTen7evk2+1e3j8bU
	LHkI/DL7aDV/fjuHNdjCU2bEKn5lISw96GVPdyqWocAvtGX5c+c8iQlQ8xuRZPHbFNjIpgCjeFK
	HlXYi30Pc7AUP8+7AFhKryEs3gN3lDpwBRcRXrKF7KWrE3WASN2JyMqYIpi5kpbYsU1QC1nO+fB
	d8gRxVE4htiqtjgrjNIH9ZqgARj0CudjlbS059woTk2glP2w3UW4+S/QypGNhX1LXUWdU9w==
X-Received: by 2002:a05:6402:5686:b0:6bc:9126:d63e with SMTP id
 4fb4d7f45d1cf-6bc9c6c675bmr4550767a12.19.1796565893196; Sun, 06 Dec 2026
 06:04:53 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-5-koray.fra@gmail.com>
 <CAOQ4uxj3aP3pc7hhBe7FeQvcAuhq0HpHqKjudLYfEQT553actA@mail.gmail.com> <DNDPDAPAYIGC.3BI81Y22Q8QNT@gmail.com>
In-Reply-To: <DNDPDAPAYIGC.3BI81Y22Q8QNT@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 15:04:41 +0100
X-Gm-Features: Aa3M54pXVPYByQ1o2DFIiv63lkfI5bFmzc8l7VnoBRmHMXU0A-9WdFw2q-noWKQ
Message-ID: <CAOQ4uxhkD4aQ8=gvh=3LXsmePyFEpifO1E-cWQkd5z4vgCjumQ@mail.gmail.com>
Subject: Re: [PATCH v5 04/12] fs: switch fileattr_set_prepare() to xflags and
 refactor projid check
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

On Sun, Dec 6, 2026 at 3:00=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> On Sun Dec 6, 2026 at 1:19 PM CET, Amir Goldstein wrote:
> > On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
> >>
> >> In preparation for the addition of masks to the fileattr API, switch
> >> fileattr_set_prepare() checks from using FS_*_FL flags to FS_XFLAG_*
> >> xflags and refactor project ID value check to be cleaner.
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  fs/file_attr.c | 30 ++++++++++++++++++++----------
> >>  1 file changed, 20 insertions(+), 10 deletions(-)
> >>
> >> diff --git a/fs/file_attr.c b/fs/file_attr.c
> >> index 77e2f1bc22ad..c1a0272f1a83 100644
> >> --- a/fs/file_attr.c
> >> +++ b/fs/file_attr.c
> >> @@ -74,6 +74,14 @@ void fileattr_fill_flags(struct file_kattr *fa, u32=
 flags)
> >>  }
> >>  EXPORT_SYMBOL(fileattr_fill_flags);
> >>
> >> +static u32 xflags_to_flags(u32 xflags)
> >> +{
> >> +       struct file_kattr tmp =3D {};
> >> +
> >> +       fileattr_fill_xflags(&tmp, xflags);
> >> +       return tmp.flags;
> >> +}
> >> +
> >>  /**
> >>   * vfs_fileattr_get - retrieve miscellaneous file attributes
> >>   * @dentry:    the object to retrieve from
> >> @@ -201,17 +209,20 @@ static int fileattr_set_prepare(struct inode *in=
ode,
> >>                               const struct file_kattr *old_ma,
> >>                               struct file_kattr *fa)
> >>  {
> >> +       u32 changed =3D (fa->fsx_xflags ^ old_ma->fsx_xflags) & FSX_FS=
XATTR_MASK;
> >>         int err;
> >>
> >>         /*
> >>          * The IMMUTABLE and APPEND_ONLY flags can only be changed by
> >>          * the relevant capability.
> >>          */
> >> -       if ((fa->flags ^ old_ma->flags) & (FS_APPEND_FL | FS_IMMUTABLE=
_FL) &&
> >> +       if (changed & (FS_XFLAG_APPEND | FS_XFLAG_IMMUTABLE) &&
> >>             !capable(CAP_LINUX_IMMUTABLE))
> >>                 return -EPERM;
> >>
> >> -       err =3D fscrypt_prepare_setflags(inode, old_ma->flags, fa->fla=
gs);
> >> +       err =3D fscrypt_prepare_setflags(inode,
> >> +                                      xflags_to_flags(old_ma->fsx_xfl=
ags),
> >> +                                      xflags_to_flags(fa->fsx_xflags)=
);
> >
> > Why is this needed?
> > fa->flags and old_ma->flags are kept in sync with fsx_xflags by the
> > VFS in all paths,
> Right,
> > including the masks conversions,
> > and fscrypt only cares about a newly set CASEFOLD flag.
> > I think this hunk can be dropped and xflags_to_flags() can be introduce=
d
> > in the patch that first needs it.
>
> but wouldn't it be better to keep it for consistency, since from now on
> set_prepare should only handle xflags, and not rely on the assumption
> that flags is kept up to date?
>
> Though since right now it is kept up to date in all paths, we would just
> need to be careful in later patches and wait until fscrypt_prepare_setfla=
gs
> is switched to xflags (?).
>

I think it need to be switched to xlags with signature and name change
as we discussed in v2, but for now, I think it is a bit of an overkill, so
a simple TODO: comment will do and no need for the xflags_to_flags().

Thanks,
Amir.
