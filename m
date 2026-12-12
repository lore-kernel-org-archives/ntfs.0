Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039812;
	b=cp3Syho0kjNnSx56kPGnAxonm23tehWNkeCtI5oGhH3f27N3xMojKERvchgHjrtYOmFj
	 2G/G04UMV2VMk2vW+J61wtOFxJLfvBDzNGrrsP826CRoZBEdJcq9/0RMzeL7ON29+PurM
	 /RmuuBmLJWQqRg88butra7iDnVGC/c35XFcx2GWUKx63Re03pc7n3vlb+xSuPawl3DMfR
	 wYxRWTFq4rnMVN8zcCVKJrjHlSZTvAU/3MnFKHTIDJmtjTfEoRycuiTLdczU8NffsRfAi
	 lghNASiWv4hXHS4f8Fg1HtkFMJL/gvuY66ZxJWm6kLsEQTZO2ZcaKB2rKupY1xH+mXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039812;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HGTUTGczEXnqyTdv/uYRIWaGzol2h5MUW2uxiBUDqc0=;
	b=l6NLB8xbLHcl/s2gbnA2fwJFWvNqoCpmthyvTAJuGRsjDP+56XWDO/w+FMrA5G2De5m0
	 eoBYvDFmbJD1XWLQj0d7yYENWcL/k+6WWbn/0sIl4qjpqpe+vnXaRpelgML80elNDIIGB
	 X/ti5a6/GVdDpkuJOxk9Y3Y5vP5CHVjbm731fnNF9sJY9eaQyoDcblQpa51tHd9CDEh3i
	 SUJCtYOqqtfVSqObu4fdp9Q+/n4Bwy1jN7orsIqNOoYV7BIdFZnvIRhRIX3udPhsojrBJ
	 Rwnk7XtKf4LQMrdMbVc5EH4jQ0nCyohfYXHWccV0eo20LTk9WXx8n2kUnRXVDXLbtvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kcivf65Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 215E1606A329
	for <ntfs@lists.linux.dev>; Sat, 12 Dec 2026 01:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kcivf65Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8D6E1F01564
	for <ntfs@lists.linux.dev>; Sat, 12 Dec 2026 01:43:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039811;
	bh=HGTUTGczEXnqyTdv/uYRIWaGzol2h5MUW2uxiBUDqc0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Kcivf65QG5i24RAKxGTirbQJXWvbQ/bFxKG9vFNreS0Fa+IKKmLS8Q+cOjDlYvfCM
	 8EV/Yhhsb59DdOAa2Qh2Dx1iuVvZWJAj7lFkqqXe+Qk8C1uuq2HtjcqeIt8NlufG14
	 7QMrPK7uiPypPNaC+b5JtNFMiS2nbl380yqgKJc0h4ZC5Wlhq0znRVdGYm+wp85vF4
	 zfDi1ahOyQKljjX5dHeDFMF+5p1qtGeZEAOKOn0EtV+WqvvVAPwuJ7jcjtMi/4csqL
	 rA0XMYpj4ILKaz1qlzDfa6StVRv7Cd34gNrkoUU1rBGrPti3qN9hZYAosJ/tRu23MO
	 lFKU87/Ak5KIw==
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso1705368a12.3
        for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 17:43:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHn+OJgr5VYo40fKm8U6/O+NULgkvxHcNXqQQj+WzrBBDMK3HgZr/h+gRZt83CyLz1KIN1Y@lists.linux.dev
X-Gm-Message-State: AB4q+uE9hq096JkytomSIcy6rl5IAXgTB4FTHbppYGJnJf4RpD75Dy4h
	JcZbMgw0H1HJ0RgUXj+qIatcmQ5A+1te371NgzepTZunAIp9KzA3snogSekkVtop3tCIMgZtrHR
	ChJOsfXrKBAZO635dXJWu35QmnawoQH0=
X-Received: by 2002:a05:6402:c51a:20b0:6ba:2b11:9e21 with SMTP id
 4fb4d7f45d1cf-6c36c66db2emr30135a12.23.1797039810323; Fri, 11 Dec 2026
 17:43:30 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211142232.51609-1-joasantonio108@gmail.com>
In-Reply-To: <20261211142232.51609-1-joasantonio108@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sat, 12 Dec 2026 10:43:17 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_ieqF7NtaLhOmqGR-wVs4xcqk2KeLYRJjGYX4KqcgvRQ@mail.gmail.com>
X-Gm-Features: Aa3M54pzXfuCLUC-E8MZ8MDbGGSkByARtqdbP6NuSwZWLay8eI-5WTzLLVU2tYg
Message-ID: <CAKYAXd_ieqF7NtaLhOmqGR-wVs4xcqk2KeLYRJjGYX4KqcgvRQ@mail.gmail.com>
Subject: Re: [PATCH] ntfs: reload the extent inode array after retaking extent_lock
To: Joas Antonio dos Santos <joasantonio108@gmail.com>
Cc: hyc.lee@gmail.com, ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 11:22=E2=80=AFPM Joas Antonio dos Santos
<joasantonio108@gmail.com> wrote:
>
> map_extent_mft_record() reads base_ni->ext.extent_ntfs_inos into
> extent_nis under extent_lock, drops the lock to allocate and map a new
> extent inode, and then retakes the lock to check whether another task
> attached the same extent in the meantime. That check still walks the
> extent_nis pointer read before the lock was dropped, up to the current
> nr_extents.
>
> If another task attached extents in between, the array may have been
> reallocated and the old one freed with kvfree(), or it may not have
> existed at all when nr_extents was 0, so the loop reads freed memory or
> dereferences NULL.
>
> Reload the array pointer after retaking the lock.
>
> Found by code review; build-tested only, not runtime-tested.
>
> Fixes: 115380f9a2f9 ("ntfs: update mft operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Joas Antonio dos Santos <joasantonio108@gmail.com>
Applied it to #ntfs-next.
Thanks!
