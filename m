Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A40606A687
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 11:03:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UF/91TU2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SpeknrrB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Gp+U2Ox/oWZ/SmnA5uSwtvCCEIuG8XepVNUAdGCwxvI=; b=UF/91TU2Y6VdAI
	6x4zy6gm+vBFds4oUg1GxNOwbgwuAKoAP6HBVJlUHPnICAHuMaNmPZ0PSdFAFJcfJRl4eEmX+IeHr
	gJqO95cimZKvFqH96DeVGQBi5QnSwFDsVjKOV+JhjL/sU8y5qM91+NMyuEap/2BUXH3QupAwPt9Z3
	6wQOT/pbsRVkuaFmIBKMdLkWWIYqBPyvrU3MwUVOjM1Bl0XGJenyizX4Q714JR47HxtPMQevNkz9L
	+9dooswQKwhmydlYFVIkba+n3DBZ7cIOiNhjJAS94BlBGEDxNCjbKdRkbOAUwfMnyfNe/rtoe4eb2
	TwADGtmCooxhiPXyQa2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLdX-00000007Ubj-1XIh;
	Tue, 01 Dec 2026 11:03:03 +0000
Received: from mail-yx1-xb133.google.com ([2607:f8b0:4864:20::b133])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLdU-00000007UaJ-234o
	for linux-mediatek@lists.infradead.org;
	Tue, 01 Dec 2026 11:03:02 +0000
Received: by mail-yx1-xb133.google.com with SMTP id 956f58d0204a3-67db5e13b0cso10663427d50.3
        for <linux-mediatek@lists.infradead.org>; Tue, 01 Dec 2026 03:02:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796122978; cv=none;
        d=google.com; s=arc-20260327;
        b=Mvtt35+7PazcbFtheCywS1TAuo6sQtoMgAFZEnqhHrArkiY91LHO9UYQAvGeIkCDXw
         EHabifVoSu4Vbjz8Rdh9KrB60Iv+UqmQKuJmB1YDQF4c5puJyNZhsGjEYXamcqCJk72x
         rXwfbKeCgoWBEWnR6jSKALD2o/DZsidyXzV0vc7/sq5GQXDv+C0CcP28JWZVmL0yff26
         2eh8CAOoi3yvMLOuHM1vZFe0gjPH/kgBBHhbFKl2mxZujG0Q1huW0qfemEYSS2rHgM9q
         xyzpajeI09oDsnjb7jdtw6wDz0zp8aSjD12I/Xy0I6cIT+JDrW9wxkXM+yA+yUUY1V0+
         uTpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Gp+U2Ox/oWZ/SmnA5uSwtvCCEIuG8XepVNUAdGCwxvI=;
        fh=7mYbK3WAOymgislCSNUStRA+w3/sM80mHs77geKxIQs=;
        b=U3ytgPR/Y4aKX/iXk+/Et1PBXYnkYLSlT6+JZay06+a14XNxnhTXJxTXvhMj0MUTgd
         7H3adaxgqYCysQqHkWJmmQGXC0rl7g3e3IochbdayncHphj0Q1fd8sHH9PJjsrJ4WfNW
         x7Kc/UnlE9UcuhKgUOHHAPQ2ZgMj6Xj0LL63z0QJJegHdzHQzaItKvcEG80RKMt9sJUf
         kqRy1zHijnyMLLU50xDILbARqJ2b6KfKePeLYw0sq1SmXyioZaqVOk2G+0DR5WAJQeBL
         ahsFGpiPtXqXTeP31V1wBHCB7Liof4oMW6nlE2bF/VQTx/gFgMDQ8BHWnZNApFOtzx/R
         OaIQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796122978; x=1796727778; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gp+U2Ox/oWZ/SmnA5uSwtvCCEIuG8XepVNUAdGCwxvI=;
        b=SpeknrrB/bhiQnVX4VCUmlLVqjjkzkzCYQzZYr7t7uTBD1kfsRxKUzzWzWMpKu6bSO
         RZiJAXudTsema2joEWIEFGmTxhlHYf+Cx09OfjyiN928lb++aAx/iZgH38sk7FLJLVRQ
         +d28Bz2zbz8SobDxriV6cWUZ7+YGMaWFtv3B4WfifFhMjB5Q7c6dQcipsoDSVJpQsmyS
         aO/otRRQegePJRWh2Q+Ramg6IJZOwEvTWLPb+NZkiBHEDFwzZyk+MGUQTvcPJQGSfrsw
         5zPhNYx9f7HtgWRLRUrOXV4nmLa/+uqt39RAdBc3snrX0xysfWWbFMC5SwfU0QlKZizR
         027w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122978; x=1796727778;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gp+U2Ox/oWZ/SmnA5uSwtvCCEIuG8XepVNUAdGCwxvI=;
        b=dJcdyq2HZ9jPmHZB2VbvleoOw4vM6ljvGTznmzjh2G5/r5589yyo5CwHLReOS9os39
         f+D3yP/5RxqFk+/7tuhy2XEt30ZkWtiPrV+omLhj+8Ys51Y332iQGxWQo2abjqz+bSr9
         62lrQ5+yAHp72FQ3MsylKC4DJH5XBAikgIHa9sPItI/Uiqgomr4gHN12ZXEqJm8A0EU3
         mlOjfdgEetQMvMrm0y8hnF+lK6y+INXdruFhaq0A1JpH4zdEOU90u2Z9S71IIKdMv5ES
         CM8hxeXi0cDFASvuB9FsKRZEFhgRs9nEIbFNzUN7730LpTaOvBmMpU+GC2HGnMgJL1ul
         2JIg==
X-Forwarded-Encrypted: i=1; AL+hErH0ZUQndbFvvpFfQ3jtoTbC+LYwnw3boi01UhxwnZoG7JGHgfFjv9zcCC8XrbF9L2nlUZkwlmhQOk3bKyIVOw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/2A/4l5OG9cqCpsFyYmPM0+0sJBghnlznEXA+pKqI4q68mXuHy
	7zMWY/6g1jPb6R20EknYpGPDi9hciQ3ROn4FY8sA0ANp0MHijxXSMlhwLBXGQQzzCCMxp0xJVd/
	tRfgCuqG4+fbDM09iQusx/oIz3d7fPlg=
X-Gm-Gg: AZFdTZfPcA5PZGcoQHd7x8AX9XuKTw55Z2Oc0YpUHBb4OQ24TQH0akXCas4kBcirotS
	S5DplVNQL2UM/ZqHkA9foG6owohRgRxT66qO44GwQis4/Fb2Qk4ppbpMbISggQgEva56UDazFWu
	lh5L48X0q3eMdGfmXlDxA5uq+rVQ4X3AvksG0ixKq1u+x6F7USFfKE3/dhVjRR3rKTChZmRnCwL
	tYBHonJzb3GcA+jeT2/cnkltyaqrsTcOE34pHrM9ipb/VI/QSHzmRPkeyzdPzyiSRSYsHxR5iwk
	al57CtueGaXqgTjw9/dd9mbfNj5pnjkvjXam6pCJcbhnIoCRrx4VhMm6QLKOG5hG3oz7vtRWSa+
	McftEWB8mtmm61ARTIl5hhxczGgHazdLcF31uvMx7x0pCQpK4HmxrsmK0iYErqxnYIzoE/kzryF
	CnEyCPzK8wLITnJPzadIDOp4sPUMmzcGhM8iZ3YyTdrsC0bET/KHYiJIF282SwhKCG6vT9FPEmL
	1/woDW+xqUX/SBVUcB1H7IPLoFq45jlLRCrsnatucbycDStnWJNAy6xL5nzNQ==
X-Received: by 2002:a05:690e:47c8:10b0:67c:3a93:628d with SMTP id
 956f58d0204a3-67df442315fmr8213298d50.26.1796122977886; Tue, 01 Dec 2026
 03:02:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120165908.3204369-1-shubham.paralikar@mediatek.com>
 <CAD++jLn2znz5gRT9DENbzrnwD9ZaB6QaKAH0Zeao7Oe_uSrrJQ@mail.gmail.com> <20261201104214.GX953667@black.igk.intel.com>
In-Reply-To: <20261201104214.GX953667@black.igk.intel.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Tue, 1 Dec 2026 13:02:20 +0200
X-Gm-Features: Aa3M54rxH9-yr4vow5s0f03sKz-EcMdlpr6lbnWpUZKs-GT-7K5lK-ZANPwwmF0
Message-ID: <CAHp75VcuZwh9_VGbX5vaDDARPS+Uwuy3C79PtN9qtW2J5mTYXg@mail.gmail.com>
Subject: Re: [PATCH v4 0/1] pinctrl: mediatek: Add MT8901/MT8971 ACPI driver
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Linus Walleij <linusw@kernel.org>, Shubham Paralikar <shubham.paralikar@mediatek.com>, 
	Andy Shevchenko <andy@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, Sean Wang <sean.wang@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Arnab.Layek@mediatek.com, 
	Fred-WY.Chen@mediatek.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_030300_840952_67C02F1C 
X-CRM114-Status: GOOD (  29.21  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 12:42=E2=80=AFPM Mika Westerberg
<mika.westerberg@linux.intel.com> wrote:
> On Mon, Nov 30, 2026 at 10:52:11PM +0100, Linus Walleij wrote:
> > On Fri, Nov 20, 2026 at 5:59=E2=80=AFPM Shubham Paralikar
> > <shubham.paralikar@mediatek.com> wrote:
> >
> > > MT8901 and MT8971 boot with ACPI firmware and both describe their
> > > GPIO/pinctrl controller with the same _HID, NVDA9221. The existing
> > > MediaTek Paris pinctrl drivers only probe from devicetree, so neither
> > > SoC gets pin control, GPIOs or EINT interrupts.
> > >
> > > This patch adds pinctrl-mtk-acpi, a small ACPI probe helper for Paris
> > > pin controllers, and two SoC drivers on top of it, pinctrl-mt8901 and
> > > pinctrl-mt8971. Each driver matches NVDA9221 and passes its own SoC
> > > data to the helper, which reads the "ChipId" from the controller's
> > > vendor _DSD and returns -ENODEV when the device belongs to the other
> > > SoC, so the matching driver binds.
> > >
> > > It also extends the shared Paris, common-v2 and EINT code for ACPI an=
d
> > > for these SoCs: resources mapped by index, ACPI _AEI event interrupts=
,
> > > fixed-stride pin register layouts (MT8971), skip-listed EINTs (MT8971
> > > PROCHOT), wake-event EINTs, EINT-only virtual GPIOs and bus-hold bias=
.
> > >
> > > v4 reworks the driver structure following AngeloGioacchino's review o=
f
> > > v3 and fixes the problems reported by the Sashiko AI review of v3. Th=
e
> > > full changelog is in the patch.
> > >
> > > Known issue: MT8971 suspend behaviour of EINT215 (PROCHOT, owned by
> > > firmware) is still under investigation.
> >
> > Interesting. It would be great if the ACPI experts (Andy, Mika) could
> > have a quick look at it at least.
>
> I looked at the pinctrl-mtk-acpi.c parts and one thing that stands out is
> the custom _DSD parsing. MediaTek really should be using the device
> property UUID but if that's not possible (e.g the systems are shipped out
> there already to customers) then you should add them to
> drivers/acpi/property.c::prp_guids[] table (as a separate patch) and then
> use the regular device property functions to parse it. Then you may
> possibly get rid of the pinctrl-mtk-acpi.c completely.

Thanks, Mika!
I would urge MediaTek to admit that they made a mistake with that and
they have to fix it in the next version of firmware / platform.


--=20
With Best Regards,
Andy Shevchenko

