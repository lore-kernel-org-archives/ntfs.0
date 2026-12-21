Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847628;
	b=QKtn2C29f7u6/Ri+GhFuhNNdu1cOVYeDhFLUrU1e5xF7woysgyeVbFwJw4yzp6wko6Cp
	 4Vf6OEbGb4GYfxfYIPiFxUfYOpjfCCMpuBMImIGYvRzAhsFekY4oDx7t8qlxXUvGS6Qka
	 J4nBLBKnepjTfTvKees3vwmrwt/wB1z2bMQz/NsjOyxWYQCufRSEmuxje+qvSYgDodeoA
	 sHSr57Tw6dQVi9ohaxIwcs9Lz+LTk4Kk/SENDMNg6sozWeXARGni61RRpon839AocHWbm
	 8NyDa/8sk+YedgRg9qbkhTmdzTW31D4zDbByFXkn4ML2CVMGUjSvCilhV+KsEJEWReg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847628;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sXtpfCgX8lBlOx5gCQmRuyRnESb6vwAyMZ8OebuK4ns=;
	b=2p8HoJe+In8VT0jz78ler2xHAy0wfCvnLn9jwTJuvO90fs4mMTE6xFu6AFJDOpGwZIwT
	 TtHMm8sVSSTZLgdKJVy5Es/0YPKt2vyf5QqQFnHLi/0120MZyl+D5JZvXSIT6ANIL9HeT
	 66HBbRUfO9EpPKm891Kfa71aFTmzJKr5u9CfXsfUxMliNRb9Tjn+b5IZFYws8T6uxTKml
	 aKxUYhH8k+6r4YFxdhO9v2nbqhRFg5trMBVx+wL9Ur9dlffxtD6Sqd4Vx1s9r+eU12jnZ
	 U10BTJGpsmeHrqI3p2v7Sl1U2o5Bn8VDH7PXpKXGpS8a4GcB8npSFEATH01e/2/WVIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ptfx6TZH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C35A0606A332
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 10:07:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ptfx6TZH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E0F81F000D9;
	Mon, 21 Dec 2026 10:07:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797847628;
	bh=sXtpfCgX8lBlOx5gCQmRuyRnESb6vwAyMZ8OebuK4ns=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ptfx6TZHUhoUiB2aWldhT8uW70l1oAPioah6aw8twHAcH8sDR9g0I6k5ROrZ4NhAt
	 1XoZwsrkX+eeOvq1Ggvoi8MCN+4I0FEuz39QAmAsjjLd3h8Pos1o2M/xNe3zVtDi3r
	 K1m1BtH1CyHyW9eGBoDoETo1Me8G3buX6BLReWOFU544asKQt+DI9+qJ6wPf7Xx/9u
	 OoycFGdYIubmQ5NhjDz6ShIWbjP9h/5TJR8KtsGzjkb6vWNE+suFkzpM1Acnu5jWVu
	 ndxYQaLvIJS0QOBnmaaYjwm3jRW3SVsJtt0k/tWFGWaOjf5yWXTCLlWGMLX7fhmIXs
	 MrbamNdLtEAdg==
Message-ID: <sashiko-outbox-281427@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 00/16] ntfs: add local trace events for
 filesystem-specific operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dandan Wu" <dand_wu@163.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261221095207.2997647-1-dand_wu@163.com>
References: <20261221095207.2997647-1-dand_wu@163.com>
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
Date: Mon, 21 Dec 2026 10:07:08 +0000

Sashiko has finished reviewing this 16-patch series:

- Patches 1-6, 8-10, and 13-16: no issues found.
- Patch 7 ("ntfs: trace attribute lookup, resizing and residency..."): 1
  potential issue (1 Low)
- Patch 11 ("ntfs: trace LZNT1 compressed reads and writes"): 1
  potential issue (1 Low)
- Patch 12 ("ntfs: trace volume synchronization, shutdown and errors"):
  1 potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 7, 11,
and 12.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221095207.2997=
647-1-dand_wu@163.com
