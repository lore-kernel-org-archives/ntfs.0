Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302235;
	b=JgRZU89qcZ5jq6kAmgA6DrJPcspophoCnk1qpOs3/jJ//cUWIPBk3maRqZ4Houxtkc38
	 9yS1pgWypXpyEdA17cczXxER2DIhGOS2459XR/A0rCgYB4m0JVZaGhHSESov/51E/M9ga
	 bUTZp8DKUEiyDFnQnGDuDV33pbWPWyKsx6LwXJAVviJfqreWQis0C/zAt2PCT4P3+epX6
	 iIq1upqebeBUWzs66LXWn7c9zoMnodNAPE9D5EvAHeBDnjJb90EHKlwRRLcW2PNXVRTQn
	 sJD5Pmsx/mwwVwKw0dU2GKScC3TMJma7nPo4zh3tMEBTHJFjkB72ewsIHtWjGfmY4kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302235;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vLvpAxZgypY+X3FBfL1QVHFyxNKLC950hb/7vSZ1tdM=;
	b=Zvo5+wexMQVHcTYpcltxQr15d7Axs2IZnqwlJgw+5tBN/SkHr1vCf+sgrVEO4WugaBpr
	 POGVJK6KxJ7TSwXzIYHQd49R/oherRUbuxuMLOYMx0SFLJM1pwUKyY0wShpLO3NMWGcC5
	 6adBn9f+epxMYGQGRmeztyHyJrYI5q8In9ABep5/n/+mHenI63FZY/HNmJ/76vHrXPKfz
	 8hsWjGCbN05mZyHma4L0rTNTIbErLgrqItnhLHDb9ZK3f69aF+GDccaOgl+/VUjDFoldq
	 NC/UBP2NjbQa4aqyCn7qjnY5JV2C+5siET/DrB3xsP/ZKrSwA+0hCediwY6tPUynsaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TyTVd4Ik;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88D53606A335
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 12:50:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TyTVd4Ik
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F0691F00899
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 12:50:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796302235;
	bh=vLvpAxZgypY+X3FBfL1QVHFyxNKLC950hb/7vSZ1tdM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=TyTVd4Ik1L7Ud+m1qRKLyYxPUDiMWQzge+i9L9Hdbx03z+R8UR8vsd1kDk5cMhLLI
	 xTx2qibAsjY5GorYroLUpri5qzpVhfElN7M+5S4NWu9zL4cFNP1l6y63A3KgnAvE0I
	 9iYEzq72N0+QPKXR06XgpuKI3TYH+A9FSb6f4uVzEEtqiJdYJo0vpczredDjpdBYUg
	 NtCns0nymgaxDLFT1sIGKsiN7XICA64L88iYyt9+IejNwzHUMQ2Kxi831KrmD/Q57w
	 lNe5+DSFkDXx6rtgOqQ0bDqneMZK29nQcs3YD7RaGJSiiTGPdGAjZQOb8oCInPiEf9
	 3nHO0dA+HAXTA==
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c4395d31228so2512004066b.1
        for <ntfs@lists.linux.dev>; Thu, 03 Dec 2026 04:50:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGQkonhLJs+0gvTSvaegBhIA2MYAle9qMwayI1dQ3XKbVJAZQ5SCZOzLz7M/0OiDYHHw4J8@lists.linux.dev
X-Gm-Message-State: APuU4Z/yLT/y5ZFsxF2ydHOjF4NfN2afboin/Wu/dSXC7Fa53gGqbkhS
	JmSQ0oN4zeSjIGZPcBI5816cm7BtjuUlpP26pllaqqVkH2Wq3AhB9AB2jkf9DgA3DLkYT+lRCvR
	uWzzBR4yRdpRxTRi+A8N2BgWrIDJwiRI=
X-Received: by 2002:a17:906:b04c:b0:c48:1977:e1c3 with SMTP id
 a640c23a62f3a-c513a818864mr2948441666b.21.1796302233737; Thu, 03 Dec 2026
 04:50:33 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261203053010.1836576-1-hyc.lee@gmail.com> <20261203053010.1836576-3-hyc.lee@gmail.com>
In-Reply-To: <20261203053010.1836576-3-hyc.lee@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 3 Dec 2026 21:50:19 +0900
X-Gmail-Original-Message-ID: <CAKYAXd90ZhuWk0+bSqGHwZ+yJrgX4LmLmOVNLXPZuBXJ8SaOgw@mail.gmail.com>
X-Gm-Features: Aa3M54ruUkcJpEMu_B0aopzomOCcxyoa4qJ6BbYuxsylzvC5OlRvWlUF83ytfYk
Message-ID: <CAKYAXd90ZhuWk0+bSqGHwZ+yJrgX4LmLmOVNLXPZuBXJ8SaOgw@mail.gmail.com>
Subject: Re: [PATCH 3/3] ntfs: skip remaining input when a compressed
 sub-block's output is full
To: Hyunchul Lee <hyc.lee@gmail.com>
Cc: Baolin Liu <liubaolin@kylinos.cn>, ntfs@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 2:30=E2=80=AFPM Hyunchul Lee <hyc.lee@gmail.com> wro=
te:
>
> When a sub-block's 4 KiB output slot fills up before its compressed
> input is exhausted, the leftover input is consumed one byte at a time
> as tag bytes without decoding anything. Finish the sub-block as soon
> as its output is full and skip straight to its end.
>
> Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
Applied it to #ntfs-next.
Thanks!
