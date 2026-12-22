Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797904046;
	b=sj5S/7sKydes+OnAYfpEU/gO02+duxhtURf9pyuT7Ny0boDYbnQteqJXwZQuX3QlCJYf
	 2aRyxh2ATQxNhNBNl7ba2/FpfLYPOHb+A8cEBk9l+HmYqIzGZeKFKzOymuWcNPLqYvhWd
	 wWmo682btPSO7QoNALSdpYx1odDimlwrt2MhwC/xXrCZicXjMXCkNTTwANGdQcxhTqA6e
	 ofKKIrpET+LS8XZCBEvFaX40yYAS6GQE9NKoU0hK8OVt+VjLYrAeQ9Y32KpUIojrKXOf2
	 S2Y0RkQP4SoMbXB64EObJXAIxolYp+7NmJ9erYJjBnMDri8GeuF64TF1VhVsR/kvV7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BTiRMixW223uQoWxwKpQXLlhl/iZntxrGOhBvmPD8pg=;
	b=Pze5RH2SJaUmYM5DaiE52aNj2CtjUKCBsiLAUDDiqvziW27HLchbZZIo7NjlTW3iCH7a
	 Z6ZhGFKuf3dEhpOlj88sMWqCddziK95QUXCMag1kr/fFkDmaeWKOm95UlJnjJmsPRv4ZV
	 SSBSOQDKt4G7UaEJZN56BrpTjVY9QhcFNGyMDFor/o6q87+4C5o+a/82BB7+hq42Fvb35
	 3OBShqvhuPZWQmxh5fPSfIPhUADHpEf9lkus6qR2MLceqSvVTjuM7OjXmf5JTVtjqSIgc
	 BfDiPeJbFmbne1yIewSG9fgiyCUUWzDe3/jWh+Yql0aAa/waTUedRqoZp9bjLD9Qn4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CSN8uKZi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D455606A337
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 01:47:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D455606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CSN8uKZi
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f71d900664so2784095ad.0
        for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 17:47:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797904045; cv=none;
        d=google.com; s=arc-20260327;
        b=lWFgF+yvTE/Tn2HZ1QqKhEXvs+50ndYZXHOZux2lgN49GhU/0DoLUaRPyjJMuag+Cx
         TLietysbghAOF2PnMgNkxJbt8kZcFQxFn6iHOxkhSUuEbuu4sGUm/w1VpvYy2cVQpXBM
         +cMW35z4vi+03xEZYFm504+ts/ksAtWO6Q66/UwAkFzMGJUvln7VMTyLQgZ4FaOH3Ddp
         DOpzxAMCOhdle21E9M6SRftl4qxxVNsECfjklev+9tx7hgy29DbMJ75LXBmfJOCZXhYz
         MG9c8eNazO98M/WX96dg5mzfnWwrqoGmg/7r+SSKFnkaFQCX3rOjXNk2t+V8Eh42gaQw
         zbWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BTiRMixW223uQoWxwKpQXLlhl/iZntxrGOhBvmPD8pg=;
        fh=/JRn9tsmzrJD9RgxnJEwwiKnpit5Ib6GGtMTBB51eW4=;
        b=NIZcMtuYfGs08zF7cxN2zasb1UiOxsiD4eI0Z52geOiFbGyw4/YW2vD/++RV3F58J1
         seGzyv5MC/6dUMZ7517HIqYCe/Eo+AJcPxPHnfxsHJ/Ba73zgw2bD0dbE/m7aWyJ0Q35
         iReVYsE3VrIZiWcFZCzkHsDqSWk2Lmkc8o+FK/qmVWjuNIpR3o91Dbh+ZBeCFb4VyQar
         rNpMTp0CIk1lj7/rcz8Uu3jOLwqOA0ibz/MTN7LPcTAXhlJoZgHvEcHEWkTn5zI8FAid
         NBEsY86lnTHaJ00VhHm2Pe9sEnJp1+2LmgTlBMlEUBOclUxVvx+M5wSb07DLs/xKKfNm
         RerA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904045; x=1798508845; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BTiRMixW223uQoWxwKpQXLlhl/iZntxrGOhBvmPD8pg=;
        b=CSN8uKZioiXOZfQOMWJhbYvu87+CdO4Nc4O1y9mhhpEBoIzQMAYirZOPvN9ntf6ZDG
         fQDc8ktcx03DagNvgDYCd9fqnE+rqeHNJHQ9hpIu/wXZvdXApH1diXHt7sxGA6z3fIGO
         gKxd/Sio7HvKLaFJbBY1YTf5Z+NtC3xNpJyzfC14rJec19HnZ79LIEnh8fHSDUQf4Iv3
         AWoGfu/r/YajGLocda2O6ZshgT+3p4TqDGgnLsSZSM8kqePlLjL04/Kuo0xwA/ljtdKy
         P4QOpV8YT4l0O1EnJQBa4xif2DT2LNTWyLLQNsIQ3xuckaApp4ciCZIbu4Wgp4neE8MI
         4oCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904045; x=1798508845;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BTiRMixW223uQoWxwKpQXLlhl/iZntxrGOhBvmPD8pg=;
        b=y0RPJyrtb3TYH4SABTdbc3Q34NxuvtagSA2nuME1+p8ospl332UD+lUNgGvpMYoVK0
         YXYYBfJdMRjAh68OBEI1ZvjCxm9F+hxUOO6vOibp4uw3B2nAuY/9c6uHllx3oEtoNGOx
         5KUMkeokfls9jIfJ7iiWnW25A/c4atV2SlVJoxVvWlWlqV0RErVTgoAQzUZgaRbMbv4z
         KblItS+cDrON0nEETPOFeh9e77wLWhH1KlFtFE3RhTyDSZinwMGQZWkcf9Rte/8OGmoE
         gyJ5f0JWNm2jcyKQAJyB5+roz37GpWLI41w6XL2elZi/VvoFqw24WShp64PmbHnC8gJ+
         5yYA==
X-Forwarded-Encrypted: i=1; AL+hErFTB4XzktOqTKwz+K2btKaofss3uiLmmQ4CzRRwROLWWsJz7BrNSKsL8vSL8tfH5xy/IZyy@lists.linux.dev
X-Gm-Message-State: AB4q+uFAHlmHlmKbLn2OyQJelt0VHuMWAtjqdk8ttkLRGaDWGABlQN6N
	/YMvCHEUrlcnU15EQ/1gP9XMQyzJTFHJldsvQ5DSMGgCy753Vd0cIc05/duJcvXCWkkdT7Oxi1v
	48YqyvmFqDbOhDgxUHnnXAi8Zsu+9kc0=
X-Gm-Gg: AZFdTZcJTRaClK0mRMyHpR9MMj9kea78uo1TLsH6CTvZXUHbjsVoKq1ikFMed8ldcai
	IS+T9Qu60iWh50MAPhu4sOirSMTxGY0bbnwk183WjMZHkNpWOU/MnTDmDmEtRSTCOGg+W3olUV4
	9ZhD9N1UcIqsBI021W8VpseDQCxGOY+PBOqMFXZrnkgB7oBd6zDkc3NO0MZMIFQiV8E+T/sivfR
	px7aLIlQ5V7npnLoyqvF33iPxD0tr8mvPSxBIh81GMO5nKRSMCSKpoPVfSVyNn1HaDZ0vGOIwHO
	k6y/zf2C4PMArDK5smsul5LM/Dx6/Oq40y5x8W2C53TCIan2HTW/cKB7UeIl0fU7I4thiTQenVn
	/jHD95vd45/KvOmrzKCXpmEKqeSr0C0w6yhPtTxzzdEKmI+B6fGib8TLIOsWNT7U8hpg+tx4I+z
	HgA/vCL8n6e/0NLmOTDDFInmBKAwnIkPgEiHYShg==
X-Received: by 2002:a17:902:e747:b0:2f0:6b8c:deac with SMTP id
 d9443c01a7336-2f77210ddeamr4641455ad.4.1797904044854; Mon, 21 Dec 2026
 17:47:24 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261213025856.1980788-1-rich.varone271@gmail.com>
 <ax-Lnuo15od1ZhmW@hyunchul-PC01> <CAHmmf9jAu36gLXsyOTBeP9Sk0dDMXTnyy+gEXJ0CbVMNh96q5Q@mail.gmail.com>
 <aynQX_LQZIH3EqfF@hyunchul-PC01>
In-Reply-To: <aynQX_LQZIH3EqfF@hyunchul-PC01>
From: Rich V <rich.varone271@gmail.com>
Date: Mon, 21 Dec 2026 20:47:14 -0500
X-Gm-Features: Aa3M54oW9r5ZlYzjKSmvL3QqTElyXKHkjaN-fVNBZqyQdIeYVlVyl-67h_cCBis
Message-ID: <CAHmmf9jkJjacHrzNDG8R3f1aZdY_rqrbjTycjrqJYOnh0WRHGw@mail.gmail.com>
Subject: Re: [PATCH] ntfs: accept inodes whose link count is above their
 number of names
To: Hyunchul Lee <hyc.lee@gmail.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Hyunchul,

I agree that the repair belongs in fsck, and that the kernel should
not lower the link count.

My one concern is reading. With the existing check these files cannot
be opened at all, and with errors=3Dremount-ro the volume turns
read-only. They could be opened before commit 43d83fe1c083. On my
volume it was 179 of 5,000 sampled files, and chkdsk did not mention
them.

Would you accept a patch that leaves the link count alone, warns, and
still allows such a file to be read, but refuses to unlink or rename
it until fsck has repaired it?

If you prefer to keep the check as it is, that is fine with me, and
please drop this patch.

Thanks,
Richard

On Mon, Dec 21, 2026 at 8:28=E2=80=AFPM Hyunchul Lee <hyc.lee@gmail.com> wr=
ote:
>
> Hi Richard,
>
> On Fri, Dec 18, 2026 at 12:05:58AM -0500, Rich V wrote:
> > On Mon, Dec 14, 2026 at 03:24:30PM +0900, Hyunchul Lee wrote:
> > > Have you run Windows chkdsk? If so, could you share the chkdsk or
> > > Windows event logs?
> >
> > Hi Hyunchul,
> >
> > Yes. On 2026-12-14 I ran a read-only chkdsk on the same C: volume,
> > then let autochk repair it at the next boot. Both found a volume
> > bitmap error (autochk also cleaned up two unrelated records), and
> > neither said anything about link counts or the six records I decoded.
> >
> > When I read those six records again on 2026-12-15, their link counts
> > matched their number of $FILE_NAME attributes. Five of them were last
> > changed during a Windows cumulative update, before autochk ran, so I
> > cannot tell which one changed them.
>
> Thanks for sharing th logs.
>
> Given that the volume had some inconsistencies and the link counts now
> match the number of $FILE_NAME attributes, I think we should treat
> this mismatch as a filesystem inconsistency and leave the repair to
> fsck.
>
> As you mentioned in the commit message, lowering the link count could
> cause the file's data to be freed while a directory entry still
> reference it.
>
> What do you think about keeping the existing check in the kernel and
> handling the repair in ntfsprogs-plus instead?
>
> --
> Thanks,
> Hyunchul Lee
