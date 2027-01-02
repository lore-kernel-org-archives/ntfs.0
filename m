Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798855568;
	b=rqvu12Uf5uvIoUI37qRkROHRetYxnxgU1YxxInOYUF6OTwphbALfvmz3PGP/oxiJziTE
	 kPgnLNX7aLsB1RGWje8Wtc6YKpEDb//WzUWjFM5QLWGXvMCW9zp132SrANEy14mi0wI+a
	 2yFqZ2UwKcO1k129YKCFULVIcKxUjGpH7WemjX2pmwx30hKQikH55LY6TFrCCyPbKR9F4
	 SSxvYTIBxPbBnOzOwpGACM9h8jLvEK+EJUH2qLhBDHFWaDCIQveYY6QJkSGvB1VCAj04M
	 C6aTln6UWo7dKfumAK+7vCKAxFCwWOOzmdji9DWeONNTN5Mu3M+nFNWCSTNCr8FWiqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798855568;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Wd6qe8asuT9xTaE1LQBa1fGCu9dOmFNQEWBE+0Mihy4=;
	b=EzjELTFou1+LTGeefffQ5jivrsU0sjMJA3SIASGdKVYhvK52VOVqR3UZldpqhjGMiYFH
	 S73rSm1Fts7kEDgU3VAKmsre3m2vqAMoZ9HnBVs3245+hwF27hPqOiTuYTNO89MBL3HS7
	 06oUjcPglHNwuY4uhPpnMMsB/2+SzCRby2WeERPV0hhmGuPOVVvAIYWHIHnm+2IMERul0
	 mB7bHan9u9/V9E2G1R2Ug/u4bhPFIPav39RE7ggHOw1Z89/ODxR2pkEJuXGmUKtvLoIUl
	 uwJNDyFxEfwvnig+e3uCTjRJpuVQ/ooy9o/FLDme1f5hfpjN+LcSOsjKTX/yWzzSXYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ia41fg0b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E82B8606A31F
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 02:06:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ia41fg0b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 743071F000D0
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 02:06:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798855567;
	bh=Wd6qe8asuT9xTaE1LQBa1fGCu9dOmFNQEWBE+0Mihy4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Ia41fg0bLh5xSr0nmrGSn4j4KVeqBCxK8N76hu/pxPLquHFVtXNJ02XvIXXkjNuQB
	 kLf7MDYAGCJDWdrLXlHXPuN2IFLgIg+TPnt+6Xn8pRh+NYmPvj60NxwuYciqrbpNg6
	 h7bD8lsnVdTZN3ZMUzK1RYRCL2l9hsAbEIqdaybiHtdA8dmkENr1urrPeUT9u2g/bW
	 Gk/5KD1YrfOyiPNSo9gnV4eD1/wej4v4LHXQNCUg2rwQE1MUdDQ0nZbYI0UOFpw0HX
	 zYQfyySUXTx8COy37P4irYXHzcRxluolUXVVPSO0hcZLK/ROd7nBlNXYXTuTWN6Stb
	 iUlkpBHAfB0/Q==
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6d27e65e629so14343856a12.0
        for <ntfs@lists.linux.dev>; Fri, 01 Jan 2027 18:06:07 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGtVd07k56cdBFubGi4zH4wDW5uaPHj9LetzFtcFJr0qmeGFYx5bRestf81q5Y57e36/B8H@lists.linux.dev
X-Gm-Message-State: AB4q+uE1JSFTLkhp/NUxNmHvHR0qToHWiPf7l3vjHFLfDb/6tHbA5IOU
	ktnJcIddOzqHckvjUK7XNICM6G4sNsO0d+KbmIL/4f1nXgIEuwOkDHCCRhI6RnZG2z9xEnFVg5f
	D18gsJ+xs5mTnuOU+Ciy4QvRbgOAwPiI=
X-Received: by 2002:a05:6402:4145:b0:6bb:9224:d502 with SMTP id
 4fb4d7f45d1cf-6d300d10facmr15117448a12.37.1798855566110; Fri, 01 Jan 2027
 18:06:06 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261231-ntfs-metadata-folio-nofs-v8-0-03cc4734122a@proton.me> <CAKYAXd9Mz7n_L5P-5c7tF9=6BXgKHe+AXYsN_n4sQVr4ds8cfg@mail.gmail.com>
In-Reply-To: <CAKYAXd9Mz7n_L5P-5c7tF9=6BXgKHe+AXYsN_n4sQVr4ds8cfg@mail.gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sat, 2 Jan 2027 11:05:53 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8hzvRrnYbtm9n3EHNV4=y96XHSXeoFSrVb+iMGWytjCw@mail.gmail.com>
X-Gm-Features: Aa3M54r59rnBlsnLe8hnnTJMg9l9Gr4a75W_R8lUF6Ij6tyzyI6Z4DFtcsj1O7E
Message-ID: <CAKYAXd8hzvRrnYbtm9n3EHNV4=y96XHSXeoFSrVb+iMGWytjCw@mail.gmail.com>
Subject: Re: [PATCH v8 0/9] ntfs: keep allocations under mrec_lock out of
 filesystem reclaim
To: ernest.borowski.git@proton.me
Cc: Hyunchul Lee <hyc.lee@gmail.com>, Baolin Liu <liubaolin12138@163.com>, ntfs@lists.linux.dev, 
	stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Jan 1, 2027 at 9:48=E2=80=AFAM Namjae Jeon <linkinjeon@kernel.org> =
wrote:
>
> On Fri, Jan 1, 2027 at 4:21=E2=80=AFAM Ernest Borowski via B4 Relay
> <devnull+ernest.borowski.git.proton.me@kernel.org> wrote:
> >
> > Reclaim takes the mrec_lock of an inode that it evicts with a dirty mft
> > record, so an allocation under an mrec_lock must not enter filesystem
> > reclaim. Patches 1 to 3 fix three paths that did: metadata folio reads,
> > attribute writes and readdir.
> >
> > Patches 4 to 9 fix ntfs_readdir(). It skips names when the next entry
> > is deleted between two getdents64() calls, it can deadlock with
> > the eviction of a reparse point, and up to v7.4 with fsync() when
> > the user buffer maps a file in the same directory. It also reports
> > a directory as complete that it cannot read completely, or that has
> > an empty index block. A damaged index can keep it busy for hours.
> >
> > The series applies to ntfs-next 2a9ce7ebcb9. The linux-ntfs tests [1]
> > show no regression.
> Thanks for the updates.
> If you're willing to fix the two issues raised by Sashiko on patches 5
> and 9 in follow-up patches, I'd like to apply v8 as is to ntfs-next.
> Thanks.
I've applied patches 1/9 through 4/9 to #ntfs-next. I'll pick up the
remaining patches once Sashiko's review points are resolved.
Thanks!
