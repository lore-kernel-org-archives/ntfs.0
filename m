Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798851626;
	b=YrJ54wfbkwxiYEd04SOPcMQ2wYaA1Cxp8Q3tDAsRO1cUjkEIHa0+/pBtTCDc9Bzj42Lq
	 Rq3cBEG6+cw9FOLDjpdgR79ljZymYGkerDuWkZTfojMH/3Jnuc8GtOsq7kdhk2L1E53mv
	 UeHUWc23FyTYU5jwFRbKwdlCpXILpAzBpomtPDW+SNcMHHLiEgXTiDOJ6zDzCy5G4vEwZ
	 FCC7ggy6BpXSbDfmZSYKFR0kMA5f6m5WBsFnIJIdAzNiEpKhNTgB8X0yaeRA6FiBToJKL
	 zytwzpQqeDkTCbPykJV9etlDLseLwmMWXSHTY4nIjaiyku0eDRTNYpfh0OJOpTjvAlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798851626;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uBb6VuMSOo2qg+UOm11sn/H2cnbvmuU4w5Q2qfXrqI4=;
	b=2/pYXgFlMDfSeB1EJhv/GZxiVlj+AcvPNonCd0HjTl+/SfiJ6+zgvldRU+i1+/A+6d1e
	 kv2LaNJhebfNokB2yHx3BxMZjFttCrIc04k2cfaNvN0gbHKHG+PtAVXExM2JbjHSpS2xR
	 uXr80qMm3ZAcgAimWGKKT8tMz9BZtxX/byG86AgCd7RljmVJPyibw+HMGSUkerS5aIEZq
	 fSJuEuDs6SaStypxXSpxHeb0GcXGpSvJyDeDbbQs9pazC9mosRh+c4HY/gPwcBMoH4Cfd
	 mce9GZq40I/MRiOmHZ3EwUWo8qOl4f2v1Y9Bf6DxFtKKxmBLxBv4pn8JJNlKSpgy7AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R7WIsb6B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2075606A31F
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 01:00:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R7WIsb6B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67CB71F000D2
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 01:00:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798851626;
	bh=uBb6VuMSOo2qg+UOm11sn/H2cnbvmuU4w5Q2qfXrqI4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=R7WIsb6B1KbBAH79L+dnXYDaH3Fx3fwyUNzDAjxmeE4e2j94iB9JJORkigD9lquvN
	 0dbpGIDvzHMgRjwaDEKq96RRS8r+joNc5QwpQDFUyjRc8Zr/tke8AYi8qUOj2f5BXH
	 WrG/aEJ3+lELQ2+OVou6AhPFrrrByUA1JVTnW1IVF+jFNug6wAZwpJSZlf+BRveFb1
	 rB2ViKMmLAjaPLetWEWkepYGWtehy8oFGdH9m5hukybBL6FioTWLtVzZJlkalQRK7R
	 XoeOcjvnHonAgNa+nnbWSbIDO2XSQ9mppKYw9Lz54k5XgjaqIQ/WZzwLNGtQ2cPb+x
	 aMST2HzZFFIpg==
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5678b92ac1so1040311666b.0
        for <ntfs@lists.linux.dev>; Fri, 01 Jan 2027 17:00:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHng+GC6UuSt+mXAaueCzcO20OM3PF7HVjJkOYT87JDzynTUB8AZvSqQPbHnZLwJfb11SN7@lists.linux.dev
X-Gm-Message-State: AB4q+uFYBIFXDagoNxdkZs3if3+Wznn7iSZVNWnsMHLRut1SkXUsVwzE
	2b2IvGgr29Al4nhPkzgYaqIhfFricDu3G6fTxQfgZhj5LDl9b8RHHrJq22B94iU7KqcU2ymcrUV
	hlRD2QC4/MLthAGYDHJgkWTpnPqjNf+c=
X-Received: by 2002:a17:907:3cc3:b0:c5a:ac79:55e2 with SMTP id
 a640c23a62f3a-c5aac795c15mr289069266b.42.1798851625101; Fri, 01 Jan 2027
 17:00:25 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me> <47edb7f6-5fcf-46d8-a5bc-bfd04073630f@163.com>
In-Reply-To: <47edb7f6-5fcf-46d8-a5bc-bfd04073630f@163.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sat, 2 Jan 2027 10:00:12 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-YSrQQOOVyKAypSTR5kXGCXKnwxRxk0OeKH+oh6SA_0w@mail.gmail.com>
X-Gm-Features: Aa3M54rzRM7xHBRKQTxtTxLsb2IB5f31ruffmpkmUxe5DPPGS3byajbCDPRiPtE
Message-ID: <CAKYAXd-YSrQQOOVyKAypSTR5kXGCXKnwxRxk0OeKH+oh6SA_0w@mail.gmail.com>
Subject: Re: [PATCH v9 00/16] ntfs: compressed write fixes
To: liubaolin <liubaolin12138@163.com>
Cc: ernest.borowski.git@proton.me, Hyunchul Lee <hyc.lee@gmail.com>, ntfs@lists.linux.dev, 
	stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Jan 1, 2027 at 10:55=E2=80=AFPM liubaolin <liubaolin12138@163.com> =
wrote:
>
>
>
> =E5=9C=A8 2027/1/1 01:11, Ernest Borowski via B4 Relay =E5=86=99=E9=81=93=
:
> > Writing to a compressed file on a volume whose free space is fragmented
> > overwrites other files, directory index blocks and MFT records.
> > ntfs_write_cb() asks for one contiguous run, gets a shorter one, and
> > still writes the whole compression block there. Patch 3 fixes that, and
> > the other patches fix bugs found while testing it.
> >
> > The reproducers are in https://github.com/xerrni/linux-ntfs
> > (tests/*compressed_*.sh and tests/ntfs_punch_hole_errors.sh). One
> > of them, ntfs_compressed_reread, needs patch 1 of Baolin Liu's large
> > folio series [2]. That patch applies on top of this series as it is.
> > Please take it together with this series, which lets some writes succee=
d
> > that fail today and that depend on correct reads. The series applies
>
> Hi Ernest,
>     [2] is v4 of that series; it is at v6 now, and its patch 1 is
> 20270101103427.3388463-2-baolin.liu@linux.dev, changed since v4 and
> with no open Sashiko comment.  It also takes the compressed reads off
> the block device page cache, which is where the Sashiko comment on
> 12/16 comes from.  On today's ntfs-next, 8f2594c03330, this series and
> that patch do not conflict in either order; only 01/16 fails to apply,
> against "lock named streams and base inodes in rename order" in ea.c
> and file.c, with or without that patch.
>     Namjae, taking 01/10 of my series before this one is fine with me.
Thanks for checking both series and pointing out that your patch fixes
the issue reported by Sashiko on 12/16!
I have applied your 1/10 and Ernest's 16 patches to #ntfs-next after
fixing conflicts.
