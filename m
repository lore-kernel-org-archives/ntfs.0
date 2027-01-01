Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764507;
	b=yH8y6FYy7F2KL+tHg2YPDK7iYPFXVa6TFUNStgBfcY1J8WSV4OSzeMb51Sl1+1gWHqku
	 Sj3ts/gSWQccVpQa+GTEmJgRlbf5v7GFjRhrnuIJr522tqzR3A0CPWK0CnHo+q9/ouMel
	 ielBkvgkbr+mUW4gLz1jxu0qfA0QTgK4gs1NMnOgLoqHtqWJfxt+dSaxvBRtC646czj6e
	 OHjRDd6NbV5sAxJNz5o08M7bJhA9VCMosDx/uTPpUxAb/b7Lb7+p25O9jPukHb/h2en/Z
	 q/WcGnCq5VlpDXjRDLZFk3VVfhINZiGCqQFzvjqu17RDIQ1dA3Svu97dMFmPxPLfkdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764507;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DfEJAn1s5S9NjkzCtrw+2hMF93bjcpbKwJMN0qu4/jU=;
	b=NI+SAcV3zRhdDrYIs9tfZ1i93Dfu779ch0ehC+ioyEQJNB1PRFfHT7XH0WlOkcrPzns+
	 Q0g+3uLOBZra5XmyFHe9eBzcGqcI1/LGVb4SCXv/HQ/Xp3cmbdzuDeCT2O5SoORxm9Fjj
	 1a6K9lw5hPN4hQda9Mkp/n/Y9qFUtq35ka91ciguMbuvP1bAZ3TrJH+pyMMTRPhCrXGwo
	 S+tDpcASVETcfI9vwmEs4Hr4lY97jLUaIYN8YvW8wKvmUJ3bLyPSgY6wB7YWghjSOIGfa
	 QQRf6QUrR+xgAbsQUyvBdNMAoDLRu6f6LQSFsCc4PB6tbE5UgIQfof0D5p8G8aoNesg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RhLzyC5w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 409DD606A683
	for <ntfs@lists.linux.dev>; Fri,  1 Jan 2027 00:48:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RhLzyC5w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B36DD1F000D1
	for <ntfs@lists.linux.dev>; Fri,  1 Jan 2027 00:48:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798764506;
	bh=DfEJAn1s5S9NjkzCtrw+2hMF93bjcpbKwJMN0qu4/jU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=RhLzyC5w5DG2Pqf5LObvlesZ1SioS6a+QG1l/m4aAbGHRhXb2FQHUWxeR6EGy5DkN
	 6lOnsrYl0dCwTnOU6c6VU6RqIbKJW3Cq3GN42ICyS0+I2ojvXoDHlr1NdYqTgbKKQN
	 ABzLLlron3d42NvYrLZtu7KEj1dSJUt8r21BwA6jcFi+ecdAeJeLs6lY4epRKScah4
	 dDrfU9X+70Mhf3HecH3PV+mmaCV8aLlaa9TiVujjCNAoTsW7EBUIQh5BPrlfmU8gzc
	 S1TEqzY3m4WpNjcjgni5Xh8xjCssUAf+7R/NIod9WSg1oWg58xBn4gfA629vk+0u4a
	 LXHEWTWMlWORQ==
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55abbe80d3so1177186366b.3
        for <ntfs@lists.linux.dev>; Thu, 31 Dec 2026 16:48:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF0M4/D63ZlBV5cSWdiW2+hHMPo0q7qb26U6jqyTXo3OZnZiJBsUMVgF9fVwGPaUHW2jmWY@lists.linux.dev
X-Gm-Message-State: AB4q+uEZORfkRJ3NWRpVQGblywdcstVYsYhVB/PTX9JAy0hlxo+TVgSr
	mP80BKf3GDYaspaGnxzAJFQpeEjghUtI76HgwfXv1VDKoHHcgIqeHcN3CZyWDcNu2rA4ZF657Nu
	d8yACD4fl0jKyWCL+qPwnNNDjDbVayqE=
X-Received: by 2002:a17:907:608a:b0:c59:8c12:1ccc with SMTP id
 a640c23a62f3a-c59ea82c386mr1898973566b.36.1798764505390; Thu, 31 Dec 2026
 16:48:25 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261231-ntfs-metadata-folio-nofs-v8-0-03cc4734122a@proton.me>
In-Reply-To: <20261231-ntfs-metadata-folio-nofs-v8-0-03cc4734122a@proton.me>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 1 Jan 2027 09:48:12 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9Mz7n_L5P-5c7tF9=6BXgKHe+AXYsN_n4sQVr4ds8cfg@mail.gmail.com>
X-Gm-Features: Aa3M54on38cmlzkIXBVf-d2u0OgjYf_Pp0n9wGrVznpX_ZIr9txqEbQCcOL9lDI
Message-ID: <CAKYAXd9Mz7n_L5P-5c7tF9=6BXgKHe+AXYsN_n4sQVr4ds8cfg@mail.gmail.com>
Subject: Re: [PATCH v8 0/9] ntfs: keep allocations under mrec_lock out of
 filesystem reclaim
To: ernest.borowski.git@proton.me
Cc: Hyunchul Lee <hyc.lee@gmail.com>, Baolin Liu <liubaolin12138@163.com>, ntfs@lists.linux.dev, 
	stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Jan 1, 2027 at 4:21=E2=80=AFAM Ernest Borowski via B4 Relay
<devnull+ernest.borowski.git.proton.me@kernel.org> wrote:
>
> Reclaim takes the mrec_lock of an inode that it evicts with a dirty mft
> record, so an allocation under an mrec_lock must not enter filesystem
> reclaim. Patches 1 to 3 fix three paths that did: metadata folio reads,
> attribute writes and readdir.
>
> Patches 4 to 9 fix ntfs_readdir(). It skips names when the next entry
> is deleted between two getdents64() calls, it can deadlock with
> the eviction of a reparse point, and up to v7.4 with fsync() when
> the user buffer maps a file in the same directory. It also reports
> a directory as complete that it cannot read completely, or that has
> an empty index block. A damaged index can keep it busy for hours.
>
> The series applies to ntfs-next 2a9ce7ebcb9. The linux-ntfs tests [1]
> show no regression.
Thanks for the updates.
If you're willing to fix the two issues raised by Sashiko on patches 5
and 9 in follow-up patches, I'd like to apply v8 as is to ntfs-next.
Thanks.
