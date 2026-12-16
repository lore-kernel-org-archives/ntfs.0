Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423585;
	b=KVgkQJU9YfSc1P5zSFpzl2lGn+/0HSETdJBPmMq4zM9G5sekXRdddV1VffR1OQq4Dle5
	 kZ4BFg9Wo0bT1IZcOBV8TMHYmz2sswCnnRNyVS+mLq2Bdm5jc+RUF3XYUkPe2uAFGPtHb
	 mU+QcpkCry8A0UxrDHTRCvNOXDMeU+aC89RuDIQR5CavEZ0m8XKRHNqiXPgDTGPJ85641
	 KyRZmsPWpok+C4noQIyQCl1zEGNDFEU58UQ7GB2vjYjoz3U1L19ZVzMSe74LgPgCVU6UA
	 HVTXEF9mad/DDW5+3cAgUBfAzK7W2v8uEpUEIJOKmIpE5kjbKTlw0EmSHXn9m3u/8bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423585;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=g6HlPc0Jy14cSRWO9UIlJcJgw/vYIKLqXB6i2/p0J+k=;
	b=CTXEIi/HYUnbEe2di7h4h1YqRU+/nbQxWjfgiNTnR25v05OeerXXpYBpaUKSR8LuhMAd
	 rEcyeRPRF11d3W/Id9zrGdAikYgbKBoF5J9xFOS67G3Z1Cj1P+tBqwnTl2qQuIp3FxDDD
	 1s9jmkgWJYMgHKo9U7G84XPZ8fmtzGAF6qQ6nX0IgvPlgtSVREjS08JdH6H5lAvbr9N3L
	 TG07iVmNEx6X3XfWmSl5oXPYJ7XJOCWPNiej1haEtkNC5ttJm11Zmxf7FLbSH3iQgoHL5
	 ANU7Yw1UalfCbjnyNaeh1d83Nt1afsNlY8DGj/olEautYDdkneRuZh+i2dSXB6pTQeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MiMwf3WE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FDE4606A320
	for <ntfs@lists.linux.dev>; Wed, 16 Dec 2026 12:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MiMwf3WE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42D0F1F00936
	for <ntfs@lists.linux.dev>; Wed, 16 Dec 2026 12:19:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423585;
	bh=g6HlPc0Jy14cSRWO9UIlJcJgw/vYIKLqXB6i2/p0J+k=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=MiMwf3WEeDhIbUe92WpdEXefs4RjxJft4Mo5TkHgr7YMMV710QTE3D0eQkJY5TIal
	 6gN7m3tbu50gautoc3oFnJ7FnootaWn3/f1ddAsak16CLtOsTGqVXo1utZjhIpMzkf
	 +hnob7XLgxDyP/jhJuPztiyJk34hADzmj2QUt0dzlM5G6RpF7MF7EHvdyijZyg7EVR
	 93mWOJoAIgCUQLVeluKVrpjeDJTyhxgJTzcsWriw2GGXc2ouAoAWAo4NTHt02m+Cqk
	 btDwiTY+CpHV1bJ3I1JuYZmrEfwg01teugZb4iD1ePP4tpMXokpKGKFm3yppwEN2hE
	 KEPTXXkSBHzaw==
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c516a574bffso354549066b.3
        for <ntfs@lists.linux.dev>; Wed, 16 Dec 2026 04:19:45 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFRsIDgTZq6kwnpjcOpM9e6f9zlt1w4sovi+KOauicMbi2Zbc8+BAqjs2w6E7CMKxdMSPal@lists.linux.dev
X-Gm-Message-State: AB4q+uEtGGtcMPdZMul/0PhAOK9yX7eLBRPQkEGGKH28h+lqDcitIDKJ
	t9MDOSuCgk+B8Ju1L6EEjD1FpQBmkjD50aD7+CznGz/wirpr/nfHrqi1WkSLAMKkx//BnBt4sdx
	LOT66ptEwA1tR86H5fW2sgsdgb3zr/es=
X-Received: by 2002:a17:907:728c:b0:c31:fb29:a137 with SMTP id
 a640c23a62f3a-c5675041fd0mr164337966b.21.1797423583986; Wed, 16 Dec 2026
 04:19:43 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216011243.1293773-1-hyc.lee@gmail.com>
In-Reply-To: <20261216011243.1293773-1-hyc.lee@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 16 Dec 2026 21:19:31 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9bUz+nguZwyVCj1+fL2Wz=38doZmxCPgKbgTEUznE=Wg@mail.gmail.com>
X-Gm-Features: Aa3M54q00vbc7iIVR3LLjcffUyYcvCxddrwCUwExUjXxe97sueDEqmN4YcvVCXE
Message-ID: <CAKYAXd9bUz+nguZwyVCj1+fL2Wz=38doZmxCPgKbgTEUznE=Wg@mail.gmail.com>
Subject: Re: [PATCH] ntfs: preserve write bits when the read-only attribute is unchanged
To: Hyunchul Lee <hyc.lee@gmail.com>
Cc: Baolin Liu <liubaolin@kylinos.cn>, ntfs@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 10:12=E2=80=AFAM Hyunchul Lee <hyc.lee@gmail.com> w=
rote:
>
> Changing an unrelated DOS or NTFS file attribute such as the archive
> bit can make a file with mode 0644 writable by everyone. ntfs_setxattr()
> updates all three write bits whenever any file attribute changes.
>
> Compare FILE_ATTR_READONLY in the old and new flags before replacing
> ni->flags. Update the write bits only when FILE_ATTR_READONLY changes.
>
> Fixes: fc053f05ca28 ("ntfs: add reparse and ea operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
Applied it to #ntfs-next.
Thanks!
