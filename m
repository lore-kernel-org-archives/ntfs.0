Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798520290;
	b=bqHqUuVs4Mt/Wf30OWr2VhBkARzDyNiaoAnPX/OiYj11Pybzld3Ms3+Lsll+feWjsxWc
	 5EEBammb2ibqhsUFSak6VAcJyCMYJcpSwkugd0SKXvjr99jLy3vc67kv7O3dyluG1Cs3w
	 uRBWkxZ3wkDM/x3S2Gm4JAAPsrEhNMKh2161MUuiyyIAxVMDZKBEg9iN/WcLjVAwp4Mp9
	 KQpJy5YqcLCGKTRXZTCug9o4gY29OFXmoV000l3q4F5k/EIyjqnT5HbWAdVZ9HFtdemRS
	 6iNRXfGnapmBfZ82uWbsHAnFiP0pAIzlBvdI6BJlOTEIyW1BO32Egg3/+pLCXn9tatQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798520290;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=43mbOXrOTWAStJ03XFDwc+uR2mICVmzyStPUcbBMBMw=;
	b=j5P63W50YcK8k2GFn+YSuxZBQZj7zsOcJeDYi/khgV2d+Zi9FsbQ8jkBGz4nl07x0l1Q
	 j4lYIzK43sTHI+wkhn7qAhCbg17eh5yxRFkpjJzue7BX0BSn2i0UQa3J2B9ZbrlJ/bbRJ
	 LGNaARRR17qop/scj/rphH5owStatYLVi/nL9EPKBUz59E9r2/ffMkpCO0mTaCPPa22Vu
	 L9GNZI0BbWAhYlGfern/36YoCueX9HbRdYo60atnqY1CXwcQ9Ue4cl5zrPWvZ4Il54YH2
	 2hqUfvDh7jzCywroJON+1UH8hkE7bs0GPCUFrUNvXaK2kd6Sz+qa6XjBtGik1iIHonA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jM7HZkrW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71888606A31F
	for <ntfs@lists.linux.dev>; Tue, 29 Dec 2026 04:58:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jM7HZkrW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C2911F000D9;
	Tue, 29 Dec 2026 04:58:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798520290;
	bh=43mbOXrOTWAStJ03XFDwc+uR2mICVmzyStPUcbBMBMw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jM7HZkrWSiT7QmJQK7GHEDFhFf0fP6MA0ml8+7mVq9V0AWC7JvwHUZTHgr2RbfbC1
	 h1sLy0MeAZprACEoU4Lrd3FT5qUQqRKMf4FBZuIHellaOb6ej07MATAmrcOhRpAnKt
	 Wcw4rBawm3aX+IH8o/T33s7+cx6xLI6BU6azsj48a0JbuT2XrE7l6yibafTnncHWoR
	 Pht4eUTCgZwVCF/YGKgOApidqeQqGqhvPm0WBVMudK3epg8+u1TSy4cpH0gk0M+gg9
	 RBNBPgMEJZiqQ9bJUn/nqxgA0EyNZ2RTlv3y1Ihc+HciD4SLoR18hvvRxYVo/ft85r
	 Go7q//U4M5SoA==
Message-ID: <sashiko-outbox-291161@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] ntfs: reset $LogFile with bios and mark partial
 resets dirty
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hyunchul Lee" <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261229044530.345702-1-hyc.lee@gmail.com>
References: <20261229044530.345702-1-hyc.lee@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 04:58:09 +0000

> Resetting $LogFile through the block device page cache can overwrite
> the wrong folios. With 4 KiB pages on 32-bit systems the physical
> page index wraps at 16 TiB. The reset also reads data it is about to
> overwrite and only waits for writeback of the first cluster.
>=20
> Skip holes and reject any other negative LCN before adding the offset
> within the run. Write each mapped run with 64-bit sector numbers and
> a single page of 0xff bytes. Drain the bios for each run and flush
> the device before marking the log empty. On failure, record the error
> and keep the volume read-only even with errors=3Dcontinue.
>=20
> A read-only unmount will not persist the error. If any reset bio was
> submitted or the initial mount repaired $Bitmap for $BadClus, commit
> and flush VOLUME_IS_DIRTY after dropping the reset locks. Track
> submission across runs so an early allocation failure leaves an
> untouched volume clean while a later failure still prompts chkdsk.
> Defer panic on nested errors during initial mount until the original
> reset error is reported.
>=20
> Fixes: 5218cd102aec ("ntfs: update misc operations")
> Reported-by: Victor Probio Lopes <victor.probio@gmail.com>
> Closes: https://lore.kernel.org/linux-fsdevel/CAJMVJtSLXcMaejzfGxAgm3FftJ=
xwMXi7sN1-QY3mm-ux9RJ5EQ@mail.gmail.com/
> Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229044530.3457=
02-1-hyc.lee@gmail.com?part=3D1
