Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C3C8606A31F
	for <linux-mediatek@archiver.kernel.org>; Wed, 30 Dec 2026 21:25:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2bDH6JEc;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=R/+D5YJw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DU+S6Uc9KCf54NOOFGwB/eS7JdjO2a4pDXyBtkSQKuM=; b=2bDH6JEcpz3bMU
	RQvSjWvIEIUvEi4NQcat7r3VxlCv8iRTFicXuRAGXjTnxYwGvWzlAk4DYP7yeYuDwm+KFhEmDXaZr
	hkIQCaej/+vvZsuykaRcYPs7ikYgRR2TmEKHmIoMDXQRoTceGhFR8/oW3VS/QXVEhvmDTW8hxB/x0
	bckzxscOqFQDWfQVxzVLb/30X+WsoWXt2T6ASewFgilWUrnibfm7xW0Ig121yow3947WOqQ3ASHSv
	4Z42FjhcJohh+kLVMRhOC4er1iXsRNASsEXBy257QQ1knmSLP2SM2LVqi5LnksS1plVGLt5nFawoy
	RJHbX4bJ9Tu2EOyQDhKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj1Af-00000006PyX-1iyS;
	Wed, 30 Dec 2026 21:25:21 +0000
Received: from mail-4325.protonmail.ch ([185.70.43.25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj1Ac-00000006Pxf-28hi
	for linux-mediatek@lists.infradead.org;
	Wed, 30 Dec 2026 21:25:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798665913; x=1798925113;
	bh=DU+S6Uc9KCf54NOOFGwB/eS7JdjO2a4pDXyBtkSQKuM=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=R/+D5YJw3C9Ye3vzXDcDdfxmgAu/L4F5Cbnm9ffQAXOPDhUB0gryNkJ7rmgiF650G
	 tARvUNXoSu1ra49EGPWMtFMo/pg548PFcM5/jhMuqkyVe39giCdUdOHzsTV3qawzjZ
	 Eq3+cDhQmaWoWC4ljB/jqxFddyOeSIe2MyYrJCLdqdMcS5J4d/uWHCs4JUZTF6QIIf
	 5ltMXTEn+m3RTIb2NZFWHA5XFAm8Am7jiy8q86iBFIRBb7aKyar68FCOKaqQspQE6h
	 eOY73GSlTWL5QDTJ07/gN9DlOoz5U9EjK/hMxTx01VLqNTj+eh5E6VU93PO3/257wH
	 t7rtdTc5BXaqA==
Date: Wed, 30 Dec 2026 21:25:07 +0000
To: Mario Limonciello <mario.limonciello@amd.com>
From: Cristian <cristianpacheco@protonmail.com>
Cc: Thorsten Leemhuis <regressions@leemhuis.info>, "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>, "linux-firmware@kernel.org" <linux-firmware@kernel.org>, "regressions@lists.linux.dev" <regressions@lists.linux.dev>, "nbd@nbd.name" <nbd@nbd.name>, "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, "lorenzo@kernel.org" <lorenzo@kernel.org>, "ryder.lee@mediatek.com" <ryder.lee@mediatek.com>, "shayne.chen@mediatek.com" <shayne.chen@mediatek.com>, "sean.wang@mediatek.com" <sean.wang@mediatek.com>
Subject: Re: [REGRESSION] mt7925e: TX broken on 6 GHz (no DHCP) with linux-firmware 20261124 on 7.3.x; fine on 6.18 LTS
Message-ID: <N_0hrMMjBGu3Gk0HYOF0eRYV6Zdk7k5__m1gdsBLwSMKKFi1OcjelnVYUwomWJlZiGAgwGdrqT5OsqUqKURtit5Wh45aIxsPNdcFlPM9h-0=@protonmail.com>
In-Reply-To: <42f626de-7ac0-4fa8-bd93-0ac1c9181e15@amd.com>
References: <hH7Nnr6W9EhCwq2SF8HddxIKbaTLK4eC9IaTwiKyOGg6QZ9PPPNgQNJw2HVjwHgePGwsG8WLU86CW0XdP-j1aO6-T7jbtNk9Ge5mktmNxsI=@protonmail.com> <1478cfe8-f70f-4c65-b3e0-800e2d04d384@leemhuis.info> <92810cdd-200d-4a93-874d-a3fb227617d5@app.fastmail.com> <2359851e-c153-4ac0-bc1c-94cddf2cb1a2@leemhuis.info> <0ef5750f-d5e2-4428-9401-df4867096ca7@amd.com> <3a2bf455-835d-4537-9c4c-85b628a27c6d@leemhuis.info> <09dcd97c-cce2-4dc9-a176-098bfebbb48a@amd.com> <78d5290b-531c-4267-aa45-61590c8b3d9b@leemhuis.info> <42f626de-7ac0-4fa8-bd93-0ac1c9181e15@amd.com>
Feedback-ID: 5024784:user:proton
X-Pm-Message-ID: ffeb0b6150f576dc68379e0ce741d499353c0ae3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_132518_719172_A4A68371 
X-CRM114-Status: GOOD (  33.64  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/22/26 03:43, Mario Limonciello wrote:
> It's the holidays.  I really think getting more info (such as a bisect
> with the "bad" firmware in place) will help decide which way to move the
> needle.

Agreed, I will bisect the kernel with the bad firmware in place when I
am back at my desk in early January.

In the meantime, two other users have reported the same problem on the
revert MR (https://gitlab.com/kernel-firmware/linux-firmware/-/merge_reques=
ts/1448):

- ThinkPad P14s Gen 6 AMD, same MT7925 [14c3:7925] / [17aa:e025],
  kernel 7.3.11, 5 GHz to a FRITZ!Box 7590: with 20261126 (15110556),
  iperf3 TX drops to under 1 Mbit/s with hundreds of retransmissions,
  while iw still reports VHT-MCS 7. With 20261016 it gets 286-409 Mbit/s.
  They also report that the Bluetooth firmware shipped with it
  (20261126113256, 9a4b898c) fails with "Execution of wmt command
  timed out".

- NETGEAR WiFi 7 USB adapter (mt7925u, 0846:9072), kernel 7.4.0,
  5 GHz: with 20261126, ping to the router reaches 1-2 seconds on
  average and downloads stall. With 20261016 it is back to a few ms.

So 15110556 is bad on PCIe and USB, on 7.3.x and 7.4, and with
three different APs. That makes a driver change between 6.18 and 7.3
less likely to be the only cause, at least for 15110556. Note that I
tested 6.18 with 20261016 (5a3f625f), not with 15110556.

For both of them 20261016 works on 5 GHz. For me 20261016 breaks 6 GHz
and degrades 5 GHz, which is why the MR goes back to 20260813. I have
asked them to test 20260813 as well, so that we know the revert target
is safe on their setups too.

The bad firmware is now in tag 20261224, so distributions are shipping
it (Arch has linux-firmware-mediatek 20261224).

Thanks,
Cristian Pacheco





Sent with Proton Mail secure email.

On Tuesday, December 22nd, 2026 at 3:43 AM, Mario Limonciello <mario.limonc=
iello@amd.com> wrote:

>=20
>=20
> On 12/22/26 03:40, Thorsten Leemhuis wrote:
> > On 14.12.26 14:41, Mario Limonciello wrote:
> >> On 12/14/26 04:39, Thorsten Leemhuis wrote:
> >>> On 12/4/26 15:22, Mario Limonciello wrote:
> >>>> On 12/4/26 01:40, Thorsten Leemhuis wrote:
> >>>>> On 12/2/26 21:46, Cristian Pacheco wrote:
> >>>>>> In-Reply-To: <1478cfe8-f70f-4c65-b3e0-800e2d04d384@leemhuis.info>
> >>>>>> Subject: Re: [REGRESSION] mt7925e: TX broken on 6 GHz (no DHCP) wi=
th
> >>>>>> linux-firmware 20261124 on 7.3.x; fine on 6.18 LTS
> >>>>>> On 12/2/26 11:34, Thorsten Leemhuis wrote:
> >>>>>>> Thx for the report. In case there is no reply here soon, please
> >>>>>>> report
> >>>>>>> an issue in https://gitlab.com/kernel-firmware/linux-firmware and=
 ask
> >>>>>>> for a revert while describing the problem, as this from what I sh=
ould
> >>>>>>> not happen, as explained in
> >>>>>>> Documentation/driver-api/firmware/firmware-usage-guidelines.rst.
> >>>>>> Thanks, Thorsten. Issues appear to be disabled on that project: th=
ere
> >>>>>> is no Issues entry, and /-/issues/new returns 404 even when logged=
 in.
> >>>>> Ohh, that must have changed recently, as I think the path I outline=
d
> >>>>> worked a few months ago for two other reverts (or I'm confused).
> >>>>     I accepted pull requests from the robot from
> >>>> Mediatek requested firmware changes.
> >>>>
> >>>> If a revert is needed and Mediatek agrees; send a PR with a revert.
> >>>
> >>> Well, a week went by and Mediatek afaics didn't even react from what =
I
> >>> see in this thread and the recent comment from Cristian in the follow=
ing
> >>> draft with a revert (or am I missing something?):
> >>> https://gitlab.com/kernel-firmware/linux-firmware/-/merge_requests/14=
48
> >>>
> >>> What now? Wait longer? Or revert to enforce our rules?
> >>
> >> Has anyone figured out why 6.18.y is OK and 7.3 isn't?
> >
> > Does that matter? If Linux' rules wrt to regressions apply for
> > Linux-firmware as well, then users should be free to update one without
> > changing the other without breaking anything.
>=20
> It matters to explain the issue.
>=20
> I say this because perhaps the right answer is actually to revert a
> linux kernel commit.
>=20
> >
> > At least afaics. Or am I missing something? Or do we have different rul=
es?
> >
>=20
> Gray area.
>=20
> >> I would think there is some related driver work to understand this mea=
ns.
> >>
> >> I have no problem reverrting firmware in linux-firmware but we really
> >> need the vendor's permission.
> >
> > If we don't have different rules, that the linux-firmware maintainers
> > should not have to wait for the vendors permissions. Of course it would
> > be nice to have that (especially as a revert always bears the risk or
> > introducing other regressions), but given that now another week went by
> > without any reaction from the vendor (or was there one I missed?) is
> > unfortunate.
>=20
> It's the holidays.  I really think getting more info (such as a bisect
> with the "bad" firmware in place) will help decide which way to move the
> needle.
>=20
> >
> > Ciao, Thorsten
> >
> >>    They might prefer to have a firmware> binary change.
> >>> A) An ack on a mailing list is totally fine.
> >> B) A message on the revert MR.
> >>
> >> Just something we can link to.
> >>
> >>>
>=20
> 

