Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798724050;
	b=I7tUDwM+KBJl3585lraE5iKua0aK6ZWJCidD9EeXM4rA3l863V4STba6+7Cm+MQoNpXL
	 1aAxb6TUneS6DONzIE2q6otz5mZ8Y3jFBCOCoXuLhf25zm28ODrrCxzvDacOLfsqlU3nx
	 u6XYfqFIufESEzRyt177bIbL71i9/qLrAbzue72YFFiM1kdlDGj/jLs+BMrBIgAxSrE+x
	 V3cAdLvvRpzypqOjKa5CA/XCVbjfbo7NyY7uFUV83UDZprWlooz7fJ9EHAhoBoroHo0JW
	 dNmwugwRIGi4b9RBeqt6H5Vas+DNP07mKqwgJr6xnqKLX5RuSFyp6HJvHL4Qps3KAsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798724050;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5HT6KbWL4DZfnjWA71qmEwmBKTa1juS5Tthh8g5qN38=;
	b=d8e/U6PDT0zeg1pTA1KVaJtf4LBiJCobYkE31F+6+IUuG4cJm9KnAf4nlvwBYxHpO14u
	 wgGlmH1It7cLpQUXfegfkxuZ6Ehwt75RSuz/knGmm0K4wmfABDOWayLPvpCdRVLYv7/KC
	 C1WSAYnNXgyAcSsSZCmz3gru7sjauFyo56T3Ukgii4mnUeUU7CzUl6aXrQTOH24wjNEhP
	 tcNpXbsVGyGC8bsJCszHPkT4S9/UfrTDaeIE9J2b6+PTNsI1lmqgcM0rUHRXF5T7Z0102
	 tBsoINsWAKvNK0HkYyNfqR5vBMYNMSMtCMKP/7gpozd17To7QTR8BpP677qHjtRMyxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gyHsgoIR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 974A6606A31F
	for <ntfs@lists.linux.dev>; Thu, 31 Dec 2026 13:34:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gyHsgoIR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 336851F000DC
	for <ntfs@lists.linux.dev>; Thu, 31 Dec 2026 13:34:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798724050;
	bh=5HT6KbWL4DZfnjWA71qmEwmBKTa1juS5Tthh8g5qN38=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gyHsgoIRLxDwOSoVJQB9bioqcPom78P8EQHQAWsWkJeDDHPUI+HCpO3dnnf6YQcEw
	 9hbhu2Js7M+s3gpp6sHfX50NSynh+gOGgSf0kjCGFnikNmcPsbSvZ4BYljcv6VvMnE
	 Oiqg32PvwvOJ1q9gMCbZEaAaEEyVHJDDg58gWCHSbwBCfXElMWqOMVTOK9ReIGUkRQ
	 ELfBr4p0j7irlFZQC6RM+CTLyY7j4SyQ1fhiNWTUHe8k/CNapCquXux7FVvUoFIkun
	 HUqGnyp2kEET5F2259ewPE4bkF+zf8EokA+BYslyOY1MvbC9M5mCDXdNJwLuTyf0Nv
	 DLL3HIH5RP91Q==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5a89895a31so221991866b.3
        for <ntfs@lists.linux.dev>; Thu, 31 Dec 2026 05:34:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGm1ZrN0oc0d2PINf5O/CFSzT3GrOnvaZDYGUBrO35oWYo6sbl9n/6GWlKQhtQ72HjGPMMs@lists.linux.dev
X-Gm-Message-State: AB4q+uG7SGqWL1wn77gemsblYhrffaukWD/gX38MPdGWzeiXQjwgL0Jy
	y8FX4URYNSuFuocyVV+9VDKk4qEJRiNOCnpCZPAyNOfozs9IhSslaz4Kjrq9hzP9IDG+pZqfACa
	jaiBHSx4mxvf9I++cQkakvkeaLubYr8Q=
X-Received: by 2002:a17:907:3ccc:b0:c55:8e5d:8d98 with SMTP id
 a640c23a62f3a-c59ea7ef4a7mr1766230966b.8.1798724048887; Thu, 31 Dec 2026
 05:34:08 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <azYhl65elnmzDliS@stanley.mountain>
In-Reply-To: <azYhl65elnmzDliS@stanley.mountain>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 31 Dec 2026 22:33:55 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9Kz08ydPSKNqn6+KVfq=Vc=2gvjM_7eySgR1Rc3Vvk-Q@mail.gmail.com>
X-Gm-Features: Aa3M54rqiftEeCXPR4ktkkT-wYpsF3ZAoYIZ60G1MM7cN2-AOLGISw-PzV-E4mo
Message-ID: <CAKYAXd9Kz08ydPSKNqn6+KVfq=Vc=2gvjM_7eySgR1Rc3Vvk-Q@mail.gmail.com>
Subject: Re: [PATCH] ntfs: fix error code in ntfs_attr_open()
To: Dan Carpenter <dan@pereq.eu>
Cc: Hyunchul Lee <hyc.lee@gmail.com>, Baolin Liu <liubaolin12138@163.com>, ntfs@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 31, 2026 at 10:11=E2=80=AFPM Dan Carpenter <dan@pereq.eu> wrote=
:
>
> The "err" variable is zero here because the ntfs_attr_lookup()
> succeeded.  Set it to -ENOMEM when ntfs_ucsndup() fails.
>
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Signed-off-by: Dan Carpenter <dan@pereq.eu>
Applied it with Baolin's tag to #ntfs-next.
Thanks!
