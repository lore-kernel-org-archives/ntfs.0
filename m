Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796334878;
	b=jmV8m3Tju+5hcevLPbc7n2WhigXIjo2b77Jt0lXN+ga9VwFDbOP3PALZBaY3UhdgzFNQ
	 EL2enypUsPlZRi2DgNFj8+1jehzIKrLY8KlvjLUPcVsVb8rACjKrTnKsvTtaBOdT1HQrl
	 yJFqZfe6GtvGsJ4zr73iUeKWqjm2nT5VKQDvDPJFJupzPaQmWkSscShYZWtgjaTXCH1p6
	 Fdg8MFlxRweXH0J3REEEp6roGZSLDbDh+6jVSRh5mHBZRBjA0aKCTHQTDM99nypOgsBkh
	 I1WjRjahKFQSTU+3Oct+7qdXK1MEd05G/vxFUlxl6FGdZp+rOx4Y/Xf2qYJNqhvTYwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334878;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=7RKfEgmVCAhcJm0h/lx/MzLr3wvucMsYBvXf2lIP2rA=;
	b=mFVTYRGmLA7uNEEEoLLvI42I9Ve9K2uPh6XvDfWllaeY1JZ6ckWJN/vzKByzWudtTyBj
	 rjuwWw80xq3dfETEHgO/viflkYf3zV/lGhJaz2FRxD6h6PiCl/QLh8C7YQ7o+XRNRcCF4
	 yPRNMYJF+4SHoYJ3lfSuqM8PhblaTEb3WFxt1AeVIDgZJt5Rv8oy7Eh+R16MpfDk3jkLp
	 WhE0l5Zdv0A39pSoHJcpYFp0dwn3xBJ94lV2TF0r9fcroMwZ+WavOlHHGrl0sLqkaM0cs
	 6/Unt2Z3D52kB/5YFagqsrlgLxNGm/I+pZEdZS/QNNLtZICdiqemr0Yqo0E0CHj1+Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEgXURd7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C6C606A32C
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 21:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEgXURd7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63D181F00933
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 21:54:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796334878;
	bh=7RKfEgmVCAhcJm0h/lx/MzLr3wvucMsYBvXf2lIP2rA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=dEgXURd7lhgsHpa8JGkGrFg4g5uVMREULDtqPuF9bd/zZJkJk406oO4ZozewOlnLi
	 BLCpDuLFia5f8OMZgn34lykyAxC/V3d8JJtNwk90hXqpo6213zJtIl2pKjFYGVlIF/
	 Dsd3Q7/wZw/yZACDzXeWVjEUXN+jrgVbsWAephbQMU8sdDW4hVc/9v7OoiYBnxVe13
	 rJZJ+BG9/0BdCLItIVRgc37Zyx/Z4lddsFeQ3UzMZsCo797XqWcgpx3YCdkWhcOHQI
	 2fCv9V7iQSu+YTeYG+TEIHqCs/Uy1si8spYDsiO0fkobAHeuoXbohEpjX6oJeOC7hX
	 unoGJ+Z9lAEbg==
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so62943666b.1
        for <ntfs@lists.linux.dev>; Thu, 03 Dec 2026 13:54:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH46foS7scSzfyz3PBACgwMOb3CihPnqh+9/BqSu/jReSR6pYbhIc0mucnjxYjnkYmrHJg0@lists.linux.dev
X-Gm-Message-State: APuU4Z8u+B91ai94N9ZdYzAbVeqxO+zpbyIxNqB7rhllOkS8pb/GcHfK
	tFn8ZBB1scmi3RuI927+prR4nvLTekkxV62aJh3Wp7lIec0FnArnf5VCFrEmblX7fjueMARjDoX
	Z314rPFHwxKVR1sKXu/pbryOB0lZ+qmQ=
X-Received: by 2002:a17:906:115a:b0:c1f:983f:d8a with SMTP id
 a640c23a62f3a-c513a89ec1emr2754941466b.24.1796334877048; Thu, 03 Dec 2026
 13:54:37 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261127031053.3695758-1-zhanxusheng1024@gmail.com> <6b11712d.3ba11d86.1c9c77.004c.GAE@google.com>
In-Reply-To: <6b11712d.3ba11d86.1c9c77.004c.GAE@google.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 4 Dec 2026 06:54:24 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_L_Zgg+5KpSm+zkHjaqu7sydMUNDUr-bej=+KgB5obsw@mail.gmail.com>
X-Gm-Features: Aa3M54pWaABbIcru-CJsSIltA7dIu6-EanUuWTzQNj2Iftft0EyLPEuU_bO23-Y
Message-ID: <CAKYAXd_L_Zgg+5KpSm+zkHjaqu7sydMUNDUr-bej=+KgB5obsw@mail.gmail.com>
Subject: Re: [syzbot ci] Re: ntfs: trim the sizes after a short write
To: syzbot ci <syzbot+ci21b2d842c5457359@syzkaller.appspotmail.com>
Cc: ernest.borowski.git@proton.me, hyc.lee@gmail.com, 
	linux-kernel@vger.kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev, 
	stable@vger.kernel.org, zhanxusheng1024@gmail.com, zhanxusheng@xiaomi.com, 
	syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

#syz test: https://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/ntfs.git
ntfs-next
