Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797933535;
	b=U2awdAA0VBQTo1G6wPq9lwCyAYVs0SfzkitQgOFC2tMooDCg9mXt3kXTcVe5BR4BdNvu
	 iNlIqVm1wuhwHnOm08gc6r4MXm1l6oSKuUbJuQSGqkpOm9Oqc1SGcDUkrhHjXf204KSLh
	 oMFpa0PGUyUacQq5tdTLR5YgvudGvqiYeM9RESERTxwa262ywRDoRZCv49HPdohE8UMWv
	 dIgYP33Ef84olcdmlniM+ET9lD18LbtGsz0836S4aTf4fZB/ZYbcRNsDImZme6dhrAPyb
	 /7dgkj0hBUSRZSkUP+/4DVOqkxq6ayYDOgWU+li5azSTdpHg9gq+IG3ajZMdLwrFlOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=TpK6bsqnT9jE8fTm/B1dk2/TJiNGc9o/AE8T4NsEp58=;
	b=LIKxus+7hVtwfuK0Z/Yk/aEIoRhvq0EzKreBGqeE/Q+ZT4JvLA/6JAzXIDblcBT/nrjn
	 44wCztyhIECYA8fZnrZQ6eujJ82YlaxqkdcvUUKI5kAIdZGHGQqblWMo72f3pDPySyHTO
	 uZ+HHW22RV/OZBa9knw63cIM87FvWR+gOELOgcziXATf0C7aaxcCb5xiLD9J+Vgnazyj1
	 4Y5XmdLIc4e25+x2FdcHSyTT/YyYxJ+V0z2rtNgwWFXBEYxP7wOnNbRcbhiHo21f7sFjF
	 uKOvgBgMbB5temFPAeGp1paVAaFV6CRhj52GIMuLuYWXPpwaSfyxOhunWUuwUN1X+/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bb2xUp/I";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63095606A6AC
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 09:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63095606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bb2xUp/I
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f76bb5e893so4453475ad.2
        for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 01:58:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797933535; cv=none;
        d=google.com; s=arc-20260327;
        b=mlR++kY+Nd0ob5EEdw57AFvPU1jj67wCzv3rsA7T/muTCS61p9PfZAku0Ap9mJZDdj
         b2yW4J0uDMuzKt1B0NA1OHhhygQE7Hg4ZweFTTAPRp9Iy9EvJDpxGMQDxQuCk3ZfuftS
         hwi2pQTmCxTex1puvHPy6b6qD1S1VZMHmGXJgH70jGzFZPUybehcaF35CEgdGBszVObj
         jOX7NPBPrpm1L5vSzK3y7rczU6pmaiuJUSU3Zi0xqvHOpLaCgWCNLQvn62sH4XHXDAqA
         vzgXqlfPG3B86h4e3tdtaXElKFEv9dmk2emez7SMS+E/EpRuqPKaZo0DY/L51kKX13XR
         syeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=TpK6bsqnT9jE8fTm/B1dk2/TJiNGc9o/AE8T4NsEp58=;
        fh=81ik/rL3DXD4ERvEEVYMkwfhXfNsXPpTaVHVrV6aNvw=;
        b=WcXiZZOpIOP7SBXCDjnqaRJfdHqXVop0QrIVMdrui1NrqA12Nxwtmnsy9wu36dpGXP
         FQdXJR7kDpWDlG1LszRi7WtoTLYf4E89kLNzkzziNLg2wG2DRCCMDA3xVeC1B+EDoBlK
         zzHYlqk5/9prMFMrTieSwFgZHIRI1XWdvEya7oBS1xHfS8DK9ovDma9YdKiCEV5Mfdoj
         ZZgwZyKHz2WWyBc+CEJmgTrylo6jHZPrpAbAlmuXuUV0GIQZmfq7Mdyb7+VU9xZGFw52
         CaXeXc2cyy5T3g789IeRClJYv2DcnLXLsPYA4lBqM/664V3uIYjY77ddqmcjDRi9oH28
         eS7A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797933535; x=1798538335; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TpK6bsqnT9jE8fTm/B1dk2/TJiNGc9o/AE8T4NsEp58=;
        b=bb2xUp/IZMTdJ8j2eNMCTTIE86sV0C2EZsOInSWtBhoSbxruAWo9KqRBvbNmt6DLvF
         yO+DRHtB+fcvz2rxDiUz4/bDYoNN6IleZEklE1+VXbLKNXa9RJIgxWPPMMpwSCdwS6io
         1/MnsCNGfOPLMXgY0j1v4AR4CRjPsYzzGWPeC9w+ttpozD/D1CAf4QbDn16bvGQMv4mR
         Y2CEFnOGZV0Xc00dT0F/sK2sreyDU02qRzlFOcsK3BVyTNUy+EuwaC2ROUltW3us6pGr
         84y6K1b6VBfje9m7wZlHhbiB+UxJRXnZ1BanwMT6Jo/6R28Tgq+q/SMIuLySH7I3qTPz
         7R3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797933535; x=1798538335;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TpK6bsqnT9jE8fTm/B1dk2/TJiNGc9o/AE8T4NsEp58=;
        b=nL2iAa13BsiMZ//+YxxhZTY+/D18HDW4SwVvP4nQlo+xGuiZsPEjyOqo4zv14MJFs8
         qNYFNekiXMRdr2SeH80NZmwmiJq71WUrS0tPsI2yitMnvBbe8rzuatv/Q4C9bPuNY8X2
         8w+alSAGTLEd0BgAY8xQG97JY3i8nsaI1fEwoXSLHbjjM+OXG6FtmP+GHjUmFB8pAiGe
         BC3mZTlz/bSnXwgFy4kPk1Q33jX4kngP/VbegdKg9vci6NPmGxFIkD5Xa0OrXcjNkGXN
         3RYY72xQTjpyCMSeL+npYrxxaGpak3Un/hO4V6KlZBYOYUO5m5pMcc6YoIlYFJ6dg8uB
         Z0zQ==
X-Forwarded-Encrypted: i=1; AL+hErFPIg4kBkJXmWO34H2tkgy0r5RzzsrmFuzos3tUJQwzS6pFR5JZJgu/sEBmzhypiCqzVnsA@lists.linux.dev
X-Gm-Message-State: AB4q+uHWow/B6p0eA8rSquW5ubaQr3mBsn8jr1bduGU4mSnE49ZRnNL0
	XziHsr3weK1ZZ1EdIGpu44pw7Mqn4f+MEtTaqkaAv2J2N6m5rTZ6kbc7FvpRVuXa65E1EIPpBws
	s4ZU9VrqkSdtk/8Vq7SLsY5QD6AANOak=
X-Gm-Gg: AZFdTZcr/ue8l0I/xZgybRZ6CvrthMavfXBo45pv3ApfJ4nZlTSwdF0oLpHUWR7WJze
	7LHm2ZfhyjKdYQyYvUlYqyIi4xH2Cxi7tNvUxYm56ZWbwPWMQT1KWRyIhfp7SdOaxcd1xZf4a8u
	oNt/1F3PCdpGNJ/qbQGHgIRrr3ev5K4flcoVEqPt59EjpQAdAM4JCW1FwofvdNbTBdOdInN2Mi3
	MHM3PoRGWk9S+DayuTGm+t/d6+RrOyq6p88X2IULWXrpEGgwJSw+qbOFIUp+8n+nRz9wkODgcIi
	0H+xxPaj75EIh6mnVnGJrOt7pYUY3wPgkChtXHA4Z5/Feb4+OM9zlLWGjQtyFwIz6ONoayM4hJ5
	khtX5PF9VQ7rfavBA2Z2VW9RumNzSCm2U0wY6PONWlI1F8n+z1uUVik9DtxsPjCr9BrWTd0+Dej
	BJjtWmwH+x883Lvt4/xL3Ot5TOb50itUVxWmp18fIORtf/H/0uh+8ivwbDJXnh
X-Received: by 2002:a17:902:cec8:b0:2f7:4663:be4b with SMTP id
 d9443c01a7336-2f77236e27bmr13098275ad.35.1797933534564; Tue, 22 Dec 2026
 01:58:54 -0800 (PST)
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
 <aynQX_LQZIH3EqfF@hyunchul-PC01> <CAHmmf9jkJjacHrzNDG8R3f1aZdY_rqrbjTycjrqJYOnh0WRHGw@mail.gmail.com>
 <ayoNzHW6jXjBknwp@hyunchul-PC01>
In-Reply-To: <ayoNzHW6jXjBknwp@hyunchul-PC01>
From: Rich V <rich.varone271@gmail.com>
Date: Tue, 22 Dec 2026 04:58:43 -0500
X-Gm-Features: Aa3M54q0hGv2AVIC5Pwcd_y3-1VqC54yP_1-Dpw3idjHBOpnIOzLGRpbMMNgr5s
Message-ID: <CAHmmf9ihQ=dobxaBiDCg1q4XOaSM7moAXFXKnqn_VDbvbhU2pw@mail.gmail.com>
Subject: Re: [PATCH] ntfs: accept inodes whose link count is above their
 number of names
To: Hyunchul Lee <hyc.lee@gmail.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev
Content-Type: multipart/mixed; boundary="000000000000a87e1906633605e2"

--000000000000a87e1906633605e2
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Hyunchul,

I tested this on Windows 11 Pro (10.0.26300.9711), with small NTFS
volumes that have files with a wrong link count (one too high, one too
low) and a control group with correct counts.

Windows handles all of them like the control group. With a count that
is too high, open, write, rename, add a link, delete one of two names,
replace by rename and delete all work. With a count that is too low, I
tested only reading and deleting: after deleting one of two names, the
stored count is 0 and the file can still be read by the other name,
also after a new mount. Deleting the only name of a file with link
count 2 frees its clusters. Removing a non-empty directory with link
count 2 fails with "The directory is not empty".

Windows reports the number of names (a DOS short name is not counted),
not the stored link count. On disk it only adds or subtracts one, so
the mismatch stays.

I also tested directory entries whose $FILE_NAME is missing from the
MFT record. Windows frees the file when the last $FILE_NAME in the
record is deleted, even if the stored link count is 2 and the other
directory entry still exists. Opening that entry then fails with "file
not found".

chkdsk without /f reports those directory entries as errors, but it
reports no problems for a wrong link count alone. chkdsk /f corrects
both, the link count without a message.

This may also explain my C: volume. The link counts were correct when
I read them again on December 15, after autochk had run, although its
log did not mention them.

On Linux, with the attached test disk, the driver with commit
43d83fe1c083 (ntfs-next of December 12, b327e561ac1e, built for 7.3.0)
returns EIO for every file with a wrong link count. fulldir/inside.txt
cannot be opened either, although its own link count is correct,
because its directory has a wrong one. The check is the same in
ntfs-next of December 19. The ntfs driver in Ubuntu's 7.3.0 kernel,
without that commit, opens all of them, as Windows does.

So the check looks too strict to me. Would you accept a patch that
uses the number of $FILE_NAME attributes instead of the stored link
count, for i_nlink and for deciding when to free the file, and leaves
the stored link count to fsck? That would replace my current patch,
which lowers the count.

A short version of the test is attached, so you can check it yourself:

1. Save link-count-disk.py.txt as link-count-disk.py and run "python3
link-count-disk.py make test.vhd" on Linux. It needs no root.
2. On Windows, follow the steps at the top of windows-test.txt. Each
step prints what I saw.
3. For Linux, the mount command is at the top of link-count-disk.py.
Use a fresh disk, because chkdsk /f corrects the link counts.
4. "python3 link-count-disk.py show test.vhd" prints the link counts
stored on disk, before and after.

An AI assistant (Claude) wrote the test scripts and ran the Linux
part. I ran the Windows part.

Thanks,
Richard

On Tue, Dec 22, 2026 at 12:42=E2=80=AFAM Hyunchul Lee <hyc.lee@gmail.com> w=
rote:
>
> On Mon, Dec 21, 2026 at 08:47:14PM -0500, Rich V wrote:
> > Hi Hyunchul,
> >
> > I agree that the repair belongs in fsck, and that the kernel should
> > not lower the link count.
> >
> > My one concern is reading. With the existing check these files cannot
> > be opened at all, and with errors=3Dremount-ro the volume turns
> > read-only. They could be opened before commit 43d83fe1c083. On my
> > volume it was 179 of 5,000 sampled files, and chkdsk did not mention
> > them.
> >
> I understand your concern.
>
> The commit extended the link count validation to all user inodes. I think
> we first need to determine whether this validation is too strict.
>
> > Would you accept a patch that leaves the link count alone, warns, and
> > still allows such a file to be read, but refuses to unlink or rename
> > it until fsck has repaired it?
>
> I am concerned that making only the affected files read-only on a
> read-write mount could be more confusing to users.
>
> I think it would be better to test how Windows handle these files
> while the link count mismatch is still present.
>
> >
> > If you prefer to keep the check as it is, that is fine with me, and
> > please drop this patch.
> >
> > Thanks,
> > Richard
> >
> > On Mon, Dec 21, 2026 at 8:28=E2=80=AFPM Hyunchul Lee <hyc.lee@gmail.com=
> wrote:
> > >
> > > Hi Richard,
> > >
> > > On Fri, Dec 18, 2026 at 12:05:58AM -0500, Rich V wrote:
> > > > On Mon, Dec 14, 2026 at 03:24:30PM +0900, Hyunchul Lee wrote:
> > > > > Have you run Windows chkdsk? If so, could you share the chkdsk or
> > > > > Windows event logs?
> > > >
> > > > Hi Hyunchul,
> > > >
> > > > Yes. On 2026-12-14 I ran a read-only chkdsk on the same C: volume,
> > > > then let autochk repair it at the next boot. Both found a volume
> > > > bitmap error (autochk also cleaned up two unrelated records), and
> > > > neither said anything about link counts or the six records I decode=
d.
> > > >
> > > > When I read those six records again on 2026-12-15, their link count=
s
> > > > matched their number of $FILE_NAME attributes. Five of them were la=
st
> > > > changed during a Windows cumulative update, before autochk ran, so =
I
> > > > cannot tell which one changed them.
> > >
> > > Thanks for sharing th logs.
> > >
> > > Given that the volume had some inconsistencies and the link counts no=
w
> > > match the number of $FILE_NAME attributes, I think we should treat
> > > this mismatch as a filesystem inconsistency and leave the repair to
> > > fsck.
> > >
> > > As you mentioned in the commit message, lowering the link count could
> > > cause the file's data to be freed while a directory entry still
> > > reference it.
> > >
> > > What do you think about keeping the existing check in the kernel and
> > > handling the repair in ntfsprogs-plus instead?
> > >
> > > --
> > > Thanks,
> > > Hyunchul Lee
> --
> Thanks,
> Hyunchul Lee

--000000000000a87e1906633605e2
Content-Type: text/plain; charset="US-ASCII"; name="windows-test.txt"
Content-Disposition: attachment; filename="windows-test.txt"
Content-Transfer-Encoding: base64
Content-ID: <f_mxyj5um51>
X-Attachment-Id: f_mxyj5um51

QGVjaG8gb2ZmCnJlbSBXaW5kb3dzIHRlc3QgZm9yIHRoZSBkaXNrIG1hZGUgYnkgbGluay1jb3Vu
dC1kaXNrLnB5LgpyZW0gMS4gRG91YmxlLWNsaWNrIHRlc3QudmhkIGluIFdpbmRvd3M7IGl0IGdl
dHMgYSBkcml2ZSBsZXR0ZXIsIGZvciBleGFtcGxlIEU6CnJlbSAyLiBSZW5hbWUgdGhpcyBmaWxl
IHRvIHdpbmRvd3MtdGVzdC5jbWQgYW5kIHJ1biBpdCBpbiBhIENvbW1hbmQgUHJvbXB0IHRoYXQK
cmVtICAgIHdhcyBzdGFydGVkIGFzIGFkbWluaXN0cmF0b3I6ICB3aW5kb3dzLXRlc3QuY21kIEU6
CnJlbSAzLiBFamVjdCB0aGUgZGlzaywgdGhlbjogbGluay1jb3VudC1kaXNrLnB5IHNob3cgdGVz
dC52aGQKcmVtIEVhY2ggc3RlcCBwcmludHMgd2hhdCB3ZSBzYXcgb24gV2luZG93cyAxMSBQcm8g
MTAuMC4yNjMwMC45NzExLgppZiAiJX4xIj09IiIgZWNobyB1c2FnZTogd2luZG93cy10ZXN0LmNt
ZCBFOiYgZXhpdCAvYiAyCnZvbCAlMSB8IGZpbmQgIkxJTktURVNUIiA+bnVsIHx8IChlY2hvICUx
IGlzIG5vdCB0aGUgdGVzdCBkaXNrJiBleGl0IC9iIDIpCmNkIC9kICUxXAoKZWNoby4mIGVjaG8g
WzFdIFJlYWQgZmlsZXMgd2l0aCBhIHdyb25nIGNvdW50LiBTZWVuOiBib3RoIGNhbiBiZSByZWFk
CnR5cGUga2VlcC50eHQKdHlwZSBsb3cudHh0CgplY2hvLiYgZWNobyBbMl0gTGlzdCBuYW1lcy4g
U2Vlbjogb25lIG5hbWUgZm9yIGtlZXAudHh0LCBhbHRob3VnaCBpdHMgY291bnQgaXMgMgpmc3V0
aWwgaGFyZGxpbmsgbGlzdCBrZWVwLnR4dAoKZWNoby4mIGVjaG8gWzNdIFJlYWQgYSBuYW1lIHRo
YXQgaXMgb25seSBpbiB0aGUgZGlyZWN0b3J5LiBTZWVuOiBjYW4gYmUgcmVhZAp0eXBlIHN0YWxl
Mi50eHQKCmVjaG8uJiBlY2hvIFs0XSBEZWxldGUgc3RhbGUudHh0LCB0aGUgb25seSAkRklMRV9O
QU1FIChjb3VudCAyKS4gU2Vlbjogc3RhbGUyLnR4dCBpcyBub3QgZm91bmQKZGVsIHN0YWxlLnR4
dAp0eXBlIHN0YWxlMi50eHQKCmVjaG8uJiBlY2hvIFs1XSBjaGtkc2sgd2l0aG91dCAvZi4gU2Vl
bjogbm8gcHJvYmxlbXMsIGFsdGhvdWdoIGZvdXIgY291bnRzIGFyZSB3cm9uZwpjZCAvZCAlU3lz
dGVtUm9vdCUKY2hrZHNrICUxIHwgZmluZHN0ciAvdiAvYzoiUGhhc2UgZHVyYXRpb24iIC9jOiJQ
cm9ncmVzcyIgL2M6IlN0YWdlOiAiCmNkIC9kICUxXAoKZWNoby4mIGVjaG8gWzZdIERlbGV0ZSB0
aGUgb25seSBuYW1lIG9mIGhpZ2gudHh0IChjb3VudCAyKS4gU2VlbjogOCBNaUIgbW9yZSBmcmVl
CmRpciB8IGZpbmRzdHIgL2M6ImJ5dGVzIGZyZWUiCmRlbCBoaWdoLnR4dApkaXIgfCBmaW5kc3Ry
IC9jOiJieXRlcyBmcmVlIgoKZWNoby4mIGVjaG8gWzddIERlbGV0ZSBvbmUgb2YgdHdvIG5hbWVz
IChjb3VudCAxKS4gU2VlbjogbG93Mi50eHQgY2FuIHN0aWxsIGJlIHJlYWQKZGVsIGxvdy50eHQK
dHlwZSBsb3cyLnR4dAoKZWNoby4mIGVjaG8gWzhdIFJlbW92ZSBhIGRpcmVjdG9yeSB0aGF0IGlz
IG5vdCBlbXB0eSAoY291bnQgMikuIFNlZW46IHJlZnVzZWQKcm1kaXIgZnVsbGRpcgoKZWNoby4m
IGVjaG8gWzldIGNoa2RzayAvZi4gU2Vlbjogbm8gcHJvYmxlbXMsIGJ1dCB0aGUgY291bnRzIG9u
IGRpc2sgYXJlIGNvcnJlY3QgYWZ0ZXJ3YXJkcwpjZCAvZCAlU3lzdGVtUm9vdCUKY2hrZHNrICUx
IC9mIC94IHwgZmluZHN0ciAvdiAvYzoiUGhhc2UgZHVyYXRpb24iIC9jOiJQcm9ncmVzcyIgL2M6
IlN0YWdlOiAiCg==
--000000000000a87e1906633605e2
Content-Type: text/plain; charset="US-ASCII"; name="link-count-disk.py.txt"
Content-Disposition: attachment; filename="link-count-disk.py.txt"
Content-Transfer-Encoding: base64
Content-ID: <f_mxyj5um10>
X-Attachment-Id: f_mxyj5um10

IyEvdXNyL2Jpbi9lbnYgcHl0aG9uMwoiIiJNYWtlIGEgc21hbGwgTlRGUyBkaXNrIHdpdGggd3Jv
bmcgbGluayBjb3VudHMsIG9yIHNob3cgdGhlIGNvdW50cyBvbiBpdC4KCiAgbGluay1jb3VudC1k
aXNrLnB5IG1ha2UgdGVzdC52aGQgICAgbmVlZHMgbWtudGZzLCBudGZzLTNnLCBzZmRpc2ssIHFl
bXUtaW1nCiAgbGluay1jb3VudC1kaXNrLnB5IHNob3cgdGVzdC52aGQgICAgcHJpbnRzIHRoZSBy
YXcgY291bnRzLCBjaGFuZ2VzIG5vdGhpbmcKCk5vIHJvb3QgbmVlZGVkLiBPbiBMaW51eCwgdGhl
IHZvbHVtZSBzdGFydHMgYXQgMSBNaUIgaW4gdGhlIGZpbGU6CiAgbW91bnQgLWkgLXQgbnRmcyAt
byBsb29wLG9mZnNldD0xMDQ4NTc2LHNpemVsaW1pdD02NjA2MDI4OCB0ZXN0LnZoZCAvbW50Cgog
IGZpbGUgICAgICAgICAgICAgIG5hbWVzIGluIE1GVCByZWNvcmQgICBzdG9yZWQgbGluayBjb3Vu
dAogIGdvb2QudHh0ICAgICAgICAgIDIgKGFsc28gZ29vZDIudHh0KSAgICAyICAgY29udHJvbAog
IGtlZXAudHh0ICAgICAgICAgIDEgICAgICAgICAgICAgICAgICAgICAyICAgdG9vIGhpZ2gKICBo
aWdoLnR4dCAoOCBNaUIpICAxICAgICAgICAgICAgICAgICAgICAgMiAgIHRvbyBoaWdoCiAgbG93
LnR4dCAgICAgICAgICAgMiAoYWxzbyBsb3cyLnR4dCkgICAgIDEgICB0b28gbG93CiAgZnVsbGRp
ciAgICAgICAgICAgMSAgICAgICAgICAgICAgICAgICAgIDIgICB0b28gaGlnaCwgZGlyZWN0b3J5
IG5vdCBlbXB0eQogIHN0YWxlLnR4dCAgICAgICAgIDEgICAgICAgICAgICAgICAgICAgICAyICAg
c3RhbGUyLnR4dCBpcyBvbmx5IGluIHRoZSBkaXJlY3RvcnkKIiIiCmltcG9ydCBvcywgc2h1dGls
LCBzdHJ1Y3QsIHN1YnByb2Nlc3MsIHN5cywgdGVtcGZpbGUsIHRpbWUKClNUQVJULCBTSVpFID0g
MSA8PCAyMCwgNjMgPDwgMjAgICAgICAgICMgcGFydGl0aW9uIHN0YXJ0IGFuZCBzaXplIGluIGJ5
dGVzCgoKZGVmIHJlY29yZHMoZik6CiAgICAiIiJZaWVsZCAoZmlsZSBvZmZzZXQsIHJlY29yZCkg
b2YgdGhlIE1GVCByZWNvcmRzIDY0IHRvIDk1IGluIHVzZS4iIiIKICAgIGYuc2VlayhTVEFSVCkK
ICAgIGJvb3QgPSBmLnJlYWQoNTEyKQogICAgY2x1c3RlciA9IHN0cnVjdC51bnBhY2tfZnJvbSgi
PEgiLCBib290LCAxMSlbMF0gKiBib290WzEzXQogICAgbWZ0ID0gU1RBUlQgKyBzdHJ1Y3QudW5w
YWNrX2Zyb20oIjxRIiwgYm9vdCwgNDgpWzBdICogY2x1c3RlcgogICAgZm9yIG4gaW4gcmFuZ2Uo
NjQsIDk2KTogICAgICAgICAgICAjIDEwMjQtYnl0ZSByZWNvcmRzLCBmaXJzdCBNRlQgZXh0ZW50
CiAgICAgICAgZi5zZWVrKG1mdCArIG4gKiAxMDI0KQogICAgICAgIHIgPSBieXRlYXJyYXkoZi5y
ZWFkKDEwMjQpKQogICAgICAgIGlmIHJbOjRdID09IGIiRklMRSIgYW5kIHJbMjJdICYgMToKICAg
ICAgICAgICAgZm9yIGkgaW4gMSwgMjogICAgICAgICAgICAgIyB1bmRvIHRoZSB1cGRhdGUgc2Vx
dWVuY2UKICAgICAgICAgICAgICAgIHJbaSAqIDUxMiAtIDI6aSAqIDUxMl0gPSByW3JbNF0gKyAy
ICogaTpyWzRdICsgMiAqIGkgKyAyXQogICAgICAgICAgICB5aWVsZCBtZnQgKyBuICogMTAyNCwg
cgoKCmRlZiBuYW1lcyhyKToKICAgICIiIlJldHVybiBbKGF0dHJpYnV0ZSBvZmZzZXQsIGxlbmd0
aCwgbmFtZSldIGZvciBlYWNoICRGSUxFX05BTUUuIiIiCiAgICBvdXQsIG8gPSBbXSwgc3RydWN0
LnVucGFja19mcm9tKCI8SCIsIHIsIDIwKVswXQogICAgd2hpbGUgc3RydWN0LnVucGFja19mcm9t
KCI8SSIsIHIsIG8pWzBdICE9IDB4RkZGRkZGRkY6CiAgICAgICAga2luZCwgbGVuZ3RoID0gc3Ry
dWN0LnVucGFja19mcm9tKCI8SUkiLCByLCBvKQogICAgICAgIGlmIGtpbmQgPT0gMHgzMDoKICAg
ICAgICAgICAgdiA9IG8gKyBzdHJ1Y3QudW5wYWNrX2Zyb20oIjxIIiwgciwgbyArIDIwKVswXQog
ICAgICAgICAgICBvdXQuYXBwZW5kKChvLCBsZW5ndGgsIHJbdiArIDY2OnYgKyA2NiArIDIgKiBy
W3YgKyA2NF1dLmRlY29kZSgidXRmLTE2bGUiKSkpCiAgICAgICAgbyArPSBsZW5ndGgKICAgIHJl
dHVybiBvdXQKCgpkZWYgd3JpdGUoZiwgcG9zLCByKToKICAgIHIgPSBieXRlYXJyYXkocikKICAg
IGZvciBpIGluIDEsIDI6ICAgICAgICAgICAgICAgICAgICAgIyByZWRvIHRoZSB1cGRhdGUgc2Vx
dWVuY2UKICAgICAgICByW3JbNF0gKyAyICogaTpyWzRdICsgMiAqIGkgKyAyXSA9IHJbaSAqIDUx
MiAtIDI6aSAqIDUxMl0KICAgICAgICByW2kgKiA1MTIgLSAyOmkgKiA1MTJdID0gcltyWzRdOnJb
NF0gKyAyXQogICAgZi5zZWVrKHBvcykKICAgIGYud3JpdGUocikKCgpkZWYgbWFrZShwYXRoKToK
ICAgIHdpdGggdGVtcGZpbGUuVGVtcG9yYXJ5RGlyZWN0b3J5KCkgYXMgdG1wOgogICAgICAgIHBh
cnQsIHJhdywgbW50ID0gdG1wICsgIi9wYXJ0IiwgdG1wICsgIi9yYXciLCB0bXAgKyAiL21udCIK
ICAgICAgICBvcy5ta2RpcihtbnQpCiAgICAgICAgd2l0aCBvcGVuKHBhcnQsICJ3YiIpIGFzIGY6
CiAgICAgICAgICAgIGYudHJ1bmNhdGUoU0laRSkKICAgICAgICBzdWJwcm9jZXNzLnJ1bihbIm1r
bnRmcyIsICItRiIsICItUSIsICItcSIsICItYyIsICI0MDk2IiwgIi1zIiwgIjUxMiIsICItcCIs
ICIyMDQ4IiwKICAgICAgICAgICAgICAgICAgICAgICAgIi1IIiwgIjI1NSIsICItUyIsICI2MyIs
ICItTCIsICJMSU5LVEVTVCIsIHBhcnRdLCBjaGVjaz1UcnVlLCBzdGRlcnI9c3VicHJvY2Vzcy5E
RVZOVUxMKQogICAgICAgIGZ1c2UgPSBzdWJwcm9jZXNzLlBvcGVuKFsibnRmcy0zZyIsICItbyIs
ICJub19kZXRhY2giLCBwYXJ0LCBtbnRdKQogICAgICAgIHdoaWxlIG5vdCBvcy5wYXRoLmlzbW91
bnQobW50KToKICAgICAgICAgICAgaWYgZnVzZS5wb2xsKCkgaXMgbm90IE5vbmU6CiAgICAgICAg
ICAgICAgICBzeXMuZXhpdCgibnRmcy0zZyBjb3VsZCBub3QgbW91bnQgdGhlIGltYWdlIikKICAg
ICAgICAgICAgdGltZS5zbGVlcCgwLjA1KQogICAgICAgIGZvciBuIGluICJnb29kIiwgImtlZXAi
LCAibG93IiwgInN0YWxlIjoKICAgICAgICAgICAgd2l0aCBvcGVuKGYie21udH0ve259LnR4dCIs
ICJ3IikgYXMgZjoKICAgICAgICAgICAgICAgIGYud3JpdGUoZiJjb250ZW50IG9mIHtufVxyXG4i
KQogICAgICAgICAgICBpZiBuICE9ICJrZWVwIjoKICAgICAgICAgICAgICAgIG9zLmxpbmsoZiJ7
bW50fS97bn0udHh0IiwgZiJ7bW50fS97bn0yLnR4dCIpCiAgICAgICAgd2l0aCBvcGVuKG1udCAr
ICIvaGlnaC50eHQiLCAid2IiKSBhcyBmOgogICAgICAgICAgICBmLndyaXRlKGIieCIgKiAoOCA8
PCAyMCkpCiAgICAgICAgb3MubWtkaXIobW50ICsgIi9mdWxsZGlyIikKICAgICAgICBvcGVuKG1u
dCArICIvZnVsbGRpci9pbnNpZGUudHh0IiwgInciKS5jbG9zZSgpCiAgICAgICAgc3VicHJvY2Vz
cy5ydW4oW3NodXRpbC53aGljaCgiZnVzZXJtb3VudDMiKSBvciAiZnVzZXJtb3VudCIsICItdSIs
IG1udF0sIGNoZWNrPVRydWUpCiAgICAgICAgZnVzZS53YWl0KCkgICAgICAgICAgICAgICAgICAg
ICMgaXQgaGFzIHdyaXR0ZW4gZXZlcnl0aGluZyB3aGVuIGl0IGVuZHMKICAgICAgICB3aXRoIG9w
ZW4ocmF3LCAid2IiKSBhcyBmOgogICAgICAgICAgICBmLnRydW5jYXRlKDY0IDw8IDIwKQogICAg
ICAgIHN1YnByb2Nlc3MucnVuKFsic2ZkaXNrIiwgIi1xIiwgcmF3XSwgaW5wdXQ9ZiJsYWJlbDog
ZG9zXG5zdGFydD0yMDQ4LCBzaXplPXtTSVpFIC8vIDUxMn0sIHR5cGU9N1xuIiwKICAgICAgICAg
ICAgICAgICAgICAgICB0ZXh0PVRydWUsIGNoZWNrPVRydWUpCiAgICAgICAgd2l0aCBvcGVuKHBh
cnQsICJyYiIpIGFzIHAsIG9wZW4ocmF3LCAicitiIikgYXMgZjoKICAgICAgICAgICAgZi5zZWVr
KFNUQVJUKQogICAgICAgICAgICBmLndyaXRlKHAucmVhZCgpKQogICAgICAgICAgICBmb3IgcG9z
LCByIGluIGxpc3QocmVjb3JkcyhmKSk6CiAgICAgICAgICAgICAgICBoYXZlID0gbmFtZXMocikK
ICAgICAgICAgICAgICAgIG5hbWUgPSBtaW4obiBmb3IgXywgXywgbiBpbiBoYXZlKQogICAgICAg
ICAgICAgICAgY291bnQgPSB7ImtlZXAudHh0IjogMiwgImhpZ2gudHh0IjogMiwgImZ1bGxkaXIi
OiAyLCAibG93LnR4dCI6IDF9LmdldChuYW1lKQogICAgICAgICAgICAgICAgaWYgY291bnQ6CiAg
ICAgICAgICAgICAgICAgICAgc3RydWN0LnBhY2tfaW50bygiPEgiLCByLCAxOCwgY291bnQpCiAg
ICAgICAgICAgICAgICBpZiBuYW1lID09ICJzdGFsZS50eHQiOiAgIyBkcm9wIHRoZSAkRklMRV9O
QU1FIG9mIHN0YWxlMi50eHQKICAgICAgICAgICAgICAgICAgICBvLCBsZW5ndGgsIF8gPSBuZXh0
KHggZm9yIHggaW4gaGF2ZSBpZiB4WzJdID09ICJzdGFsZTIudHh0IikKICAgICAgICAgICAgICAg
ICAgICB1c2VkID0gc3RydWN0LnVucGFja19mcm9tKCI8SSIsIHIsIDI0KVswXQogICAgICAgICAg
ICAgICAgICAgIHJbbzp1c2VkXSA9IHJbbyArIGxlbmd0aDp1c2VkXSArIGJ5dGVzKGxlbmd0aCkK
ICAgICAgICAgICAgICAgICAgICBzdHJ1Y3QucGFja19pbnRvKCI8SSIsIHIsIDI0LCB1c2VkIC0g
bGVuZ3RoKQogICAgICAgICAgICAgICAgd3JpdGUoZiwgcG9zLCByKQogICAgICAgIHN1YnByb2Nl
c3MucnVuKFsicWVtdS1pbWciLCAiY29udmVydCIsICItZiIsICJyYXciLCAiLU8iLCAidnBjIiwg
Ii1vIiwgInN1YmZvcm1hdD1maXhlZCxmb3JjZV9zaXplPW9uIiwKICAgICAgICAgICAgICAgICAg
ICAgICAgcmF3LCBwYXRoXSwgY2hlY2s9VHJ1ZSkKICAgIHNob3cocGF0aCkKCgpkZWYgc2hvdyhw
YXRoKToKICAgIHdpdGggb3BlbihwYXRoLCAicmIiKSBhcyBmOgogICAgICAgIGZvciBfLCByIGlu
IHJlY29yZHMoZik6CiAgICAgICAgICAgIGhhdmUgPSBzb3J0ZWQobiBmb3IgXywgXywgbiBpbiBu
YW1lcyhyKSkKICAgICAgICAgICAgY291bnQgPSBzdHJ1Y3QudW5wYWNrX2Zyb20oIjxIIiwgciwg
MTgpWzBdCiAgICAgICAgICAgIHByaW50KGYibGluayBjb3VudCB7Y291bnR9LCB7bGVuKGhhdmUp
fSAkRklMRV9OQU1FOiB7JywgJy5qb2luKGhhdmUpfSIpCgoKaWYgbGVuKHN5cy5hcmd2KSAhPSAz
IG9yIHN5cy5hcmd2WzFdIG5vdCBpbiAoIm1ha2UiLCAic2hvdyIpOgogICAgc3lzLmV4aXQoX19k
b2NfXykKeyJtYWtlIjogbWFrZSwgInNob3ciOiBzaG93fVtzeXMuYXJndlsxXV0oc3lzLmFyZ3Zb
Ml0pCg==
--000000000000a87e1906633605e2--
