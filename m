Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332994;
	b=dPPgUYubLFTrjh2OllUXkQjykDMVzaia1laYqq3u2cl7O7Cl4Rm2i7+eWLnofAP9zo9S
	 QFuQm8EFEi4K93Qpny8DOQnBCpSybu5ywVZ52mXiUfUBaFrfDglAD5MUZQnRi0+6R4u9M
	 LjkXJnnKjNrYFMI9nQ3rox0ypMpc7FEjkNsAFC63rnhnl353u2E2hl9HQwL58Ra5xJ9IC
	 8TwSaf0SoxMsnDvGcLfxZch4EGVPoWexOXwoAGbldb8ESMr1GnNTe70oMeqKpkqA4TBCE
	 FwGsSYY3tqe1qJpzu8ZdyC1SzQJoSozPfTDjwL38ungFExoq5WaH+TqSS93R4D5Oyeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332994;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aySlZBma3JwMfs9rhNJ5sbgyZn5ozKM85X/84zgXUkw=;
	b=sX9887ertKXq1q/1q0wwgFf8RYrgPpcmHzuc6TxRVMB0v5VmCLYCf43hLtv6XUYjlq1x
	 Dumn+y5fF/oLlyo73vcp21uqAcKOKnjUJ3ZvNSahlVHyGO06w5A+a7TzkUNzbmICIuK4i
	 VaYXI85tHwR1Pn1zll24Pg6WA65oeOXij2GR14AB7hMQ1ijOZWukDUl1igCMA3AYWhgWz
	 ieiPG9yszHHE+mZ++adUvOVyB713QEL/47juXnrngTwS7BaEwdpIIB/x0mVFom32YRdld
	 Wd+QVXRXXej/w2+jj95ITj+UY9UHwwzwdf0uzYnu5e/wUXYhmzhaouWKbZUd3RNKESg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DFRpmbw6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12F6B606A31D
	for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 11:09:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DFRpmbw6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FCB51F01565
	for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 11:09:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797332993;
	bh=aySlZBma3JwMfs9rhNJ5sbgyZn5ozKM85X/84zgXUkw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=DFRpmbw6AGCrcp7Um8tD+6WhY5dRLxQlkLHz8nWyvjKp1xU7U2/N9az7yegs6cSP7
	 uvB4C/ClshAAE4/56KJXcN2tdPM8C5mlWXa7wMpZiNaCQ1g4h7ZAw95QWcMtsI6mGe
	 RfzgWseWUqcRzuLBMDk1y9etAtx+yFj5mg87wpX4HzMmH0w842qgg5OEd895M2oEQ7
	 fZGpwD5phzjuMVTdRiDVqlejkikF5AaVRBylMjoo1fCxXL3+QMXmQ5X/A5WVaRqFtD
	 rXJTjP/xZp89Yd55U2LPTAkAALW7C9EP+I/Zy+4SWANXYss41+KDOkr7VoSgZ8iI9J
	 0rJ9VtMBsyUzA==
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso617126a12.1
        for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 03:09:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH6iN6tzYyaZrn5XUP/5pg6msTSXOE+fdLamgnDVbxZasPwqDPJ4PbX1ZVyfn9EF+k0A73e@lists.linux.dev
X-Gm-Message-State: AB4q+uG5fNAmKbs7HXOn/HCqx9SlmC3SA7pANWHVnilX7McX/PaEJXwZ
	Tx3XIDAczhdZMVAa3eyojCgIaOoSleGVQyerFkW6C8imJwfyeDPMCHGQb64Rm7qvE5VRgnb4PPF
	hftTGuTSbfjkie8vui60KoyxQglVEM0U=
X-Received: by 2002:a05:6402:4505:b0:6ba:85c8:9fd3 with SMTP id
 4fb4d7f45d1cf-6c3c6f42632mr5573396a12.31.1797332991943; Tue, 15 Dec 2026
 03:09:51 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215052156.581038-1-hyc.lee@gmail.com>
In-Reply-To: <20261215052156.581038-1-hyc.lee@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 15 Dec 2026 20:09:39 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9yYq4FXJ=kq1hJNGjMh_eh+zc_eFbtpmSpopuaEAtfRw@mail.gmail.com>
X-Gm-Features: Aa3M54qgWWWBNAtjCJXJfuf2v3BNjsggYdeiPu2Fa82qERBWqXjJ1EysX8oy_2A
Message-ID: <CAKYAXd9yYq4FXJ=kq1hJNGjMh_eh+zc_eFbtpmSpopuaEAtfRw@mail.gmail.com>
Subject: Re: [PATCH] ntfs: preserve the runlist on insert range allocation failure
To: Hyunchul Lee <hyc.lee@gmail.com>
Cc: Baolin Liu <liubaolin@kylinos.cn>, ntfs@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 2:22=E2=80=AFPM Hyunchul Lee <hyc.lee@gmail.com> wr=
ote:
>
> ntfs_rl_insert_range() splits a run or extends an adjacent run before
> allocating the replacement runlist. If allocation fails, the caller
> keeps the modified runlist, leaving a gap or overlap in the inode's
> VCN mappings.
>
> Record the merge lengths while sizing the replacement. Apply the split
> and merge adjustments only to the copied runs, then let the existing
> VCN update loop set the start of the trailing runs. This keeps the
> original runlist intact on error without changing the allocation size.
>
> Fixes: 11ccc9107dc4 ("ntfs: update runlist handling and cluster allocator=
")
> Closes: https://sashiko.dev/#/bug/linux-7a64c565-8f09-42fb-94dc-65e2b64ff=
c2b
> Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
Applied it with Baolin's tag to #ntfs-next.
Thanks!
