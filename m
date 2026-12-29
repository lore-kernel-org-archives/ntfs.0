Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798533525;
	b=zI3qc+jOuN5ANxpAlmwoqu5N5wntgl2IEtUZL0ZOC+pKxLNX90u320hX7KnRXrEMlu+s
	 3GosFPcAFESd/LL3P6LI75QkDJ6zUT7/DPGVs1hiuFo1mfc65/I18HZbm+AnGpMK7unp2
	 gArk3mDJAmPDUgoifZCNxacgqaQuMdsLxZomYk6hQCFowD/J30TnIQsblz7hPJ94ldv3a
	 Z73+CvuktLS4SXopGqAyaSklW5Efy0xIICyMbUnCXjugsjc9C2G3Vr+wj3VMBt7BMRhBa
	 yV2ku4GarVyji8NUQWiQwQ4AWoc8LyL4BzIiF6yPDNESfbDn78xsfyPYFKOK71bBiOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533525;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NkNyWY9iw5Oz5aK/KH6rP0dXULPRJxZRNQUPme3TowU=;
	b=cF52bnspwNVlDVC+vuEymwaIHifEQK7EKfEgi1HSROiHMxTyLLuMNxHKvz3tY+h9wpCd
	 xIiHUphSgisWtt6P7xroPHutZEv9CUUjEFvuT4rCQ9hvPEmh9ZClvwfv7N5h9yZR40Ibn
	 mrVlhh6QRr/xweQxZB5Zj5+dgztp5XEFCT6B+4zTKaNIRJwko4ZR0uboFOyO79SY5uWaI
	 zRd/VOlGzUoIz9/hAHquodvS33DySEBAj3WVFQ4oASfdIBhuGE+EVWZYkEJz7vqWtf5ir
	 JDu51/13zREZjF/6VZV6/uGZIfcxOYDW6YwIwkbXF7xmGa4OhtAfAJEa8nSX6WrZn7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MkKi0rRb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B29606A31F
	for <ntfs@lists.linux.dev>; Tue, 29 Dec 2026 08:38:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MkKi0rRb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8C681F000DC
	for <ntfs@lists.linux.dev>; Tue, 29 Dec 2026 08:38:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798533524;
	bh=NkNyWY9iw5Oz5aK/KH6rP0dXULPRJxZRNQUPme3TowU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=MkKi0rRb10ULYRqKh1TqdrrWvKw/B+m0BoAjNuoTHeLwK+iBkKmHJlwFi7pRvwFwc
	 hXR1ElCJbn48J2LUomVDTiH0E+VS2g/SgxbFG4lbAcQsA7/O1qHrh81HrvyDUMpc7N
	 1XB8QVuNRR9BmvsKDly+mXM+aGL4RzKscTj8BJu59HfCobWEdbsFVqpIVJv25TJIaX
	 oFoVoXvXNwtveN1X8oQxxtszKB22kOzF9t2pmn06f9JY3rhzvUBkNrgk8MJgMrUjot
	 jfTSoguB0o70C6vSFk2TAq3sQ+/hdhbrye8flP7hfP2uwmyZgsSAbopF+9Lq/HXHtw
	 hijYG6QnyItnQ==
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c566eb60272so940725666b.1
        for <ntfs@lists.linux.dev>; Tue, 29 Dec 2026 00:38:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEke8CG057qtpQ/rMVqYXIT6Q6Qf55vtDwKWSFpbl99fyGVxa3Uqy8uxs/a0fDOyII7Bwkm@lists.linux.dev
X-Gm-Message-State: AB4q+uEYaQYzpP3iFosQLGYIMddqKkB2o3ncH0ejJ/4398puVz4ANLEF
	PT1QuS8/TPE8U51q327y6o5JDQ8E5+8FgEi6UyqoumD/yV1UWVa/l8GJfW2AzbK7Z2bWIY/fauX
	e7fm2fYSsNG2ToeJ7nzliw2zyAU0forc=
X-Received: by 2002:a17:907:180a:b0:c51:f6:216a with SMTP id
 a640c23a62f3a-c59ea81c3camr1284352666b.37.1798533523495; Tue, 29 Dec 2026
 00:38:43 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261229044530.345702-1-hyc.lee@gmail.com>
In-Reply-To: <20261229044530.345702-1-hyc.lee@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 29 Dec 2026 17:38:31 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8yf4NL6QygL--haA2fC-=0A04rj3+UbxKvpPopVwDghA@mail.gmail.com>
X-Gm-Features: Aa3M54pbJzNN2RQQ9G-4EaOy6cFjMOXYCa4ZtVdiZ0OEl8bUHACjft-NAcT91qg
Message-ID: <CAKYAXd8yf4NL6QygL--haA2fC-=0A04rj3+UbxKvpPopVwDghA@mail.gmail.com>
Subject: Re: [PATCH v3] ntfs: reset $LogFile with bios and mark partial resets dirty
To: Hyunchul Lee <hyc.lee@gmail.com>
Cc: Baolin Liu <liubaolin@kylinos.cn>, ntfs@lists.linux.dev, 
	Victor Probio Lopes <victor.probio@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 1:45=E2=80=AFPM Hyunchul Lee <hyc.lee@gmail.com> wr=
ote:
>
> Resetting $LogFile through the block device page cache can overwrite
> the wrong folios. With 4 KiB pages on 32-bit systems the physical
> page index wraps at 16 TiB. The reset also reads data it is about to
> overwrite and only waits for writeback of the first cluster.
>
> Skip holes and reject any other negative LCN before adding the offset
> within the run. Write each mapped run with 64-bit sector numbers and
> a single page of 0xff bytes. Drain the bios for each run and flush
> the device before marking the log empty. On failure, record the error
> and keep the volume read-only even with errors=3Dcontinue.
>
> A read-only unmount will not persist the error. If any reset bio was
> submitted or the initial mount repaired $Bitmap for $BadClus, commit
> and flush VOLUME_IS_DIRTY after dropping the reset locks. Track
> submission across runs so an early allocation failure leaves an
> untouched volume clean while a later failure still prompts chkdsk.
> Defer panic on nested errors during initial mount until the original
> reset error is reported.
>
> Fixes: 5218cd102aec ("ntfs: update misc operations")
> Reported-by: Victor Probio Lopes <victor.probio@gmail.com>
> Closes: https://lore.kernel.org/linux-fsdevel/CAJMVJtSLXcMaejzfGxAgm3FftJ=
xwMXi7sN1-QY3mm-ux9RJ5EQ@mail.gmail.com/
> Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
Applied it to #ntfs-next.
Thanks!
