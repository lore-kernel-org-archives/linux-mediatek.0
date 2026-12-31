Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A505606A31F
	for <linux-mediatek@archiver.kernel.org>; Thu, 31 Dec 2026 19:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BZjQfjmJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JhX7EGbV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AhWacjY/dLrN9hQF8Btv79MhsC2dvb3TY8FbXsWaA6E=; b=BZjQfjmJELzAUmH2UOkvxuAh+x
	EWYKCIbrFrgjiDwc/dkNQqxfrPR3gCPJKRHCYXTUo+l28EoHnQhU28n16ksAH3cDCrI0KpQ6SRYnR
	GCBMEGH5HWISV+9QY2ua8SOqvMy3o9bxWWKgmJUatS3X3y1IgSPpuA3oBpvFRIpAShFiWs5jaxl7Q
	tEhI1TMaPULvql/G1weCr2zk2lqeB7Lw2d1PqlKNLSRFl9NZNZUQwLpDLHtw+YfeqFyT1qH/kbrfz
	GwNucx7u8PF9gkUOSQGehMixkgAxtSTrQbaYPs7dFn/asPaiNu3b4jkE6A9EgX8gemDMLcyydA7QN
	fRRfCxZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjLyW-00000000Som-37kD;
	Thu, 31 Dec 2026 19:38:12 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjLyT-00000000SoL-3LQe
	for linux-mediatek@lists.infradead.org;
	Thu, 31 Dec 2026 19:38:11 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-38aa42d64daso13934883eec.0
        for <linux-mediatek@lists.infradead.org>; Thu, 31 Dec 2026 11:38:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798745889; cv=none;
        d=google.com; s=arc-20260327;
        b=TeYJVlXYDePaXY9cpbWhZN7x4m4QNOdABwpj29I3Y8yBs/ztHqJZjWW8pZF5+VlcNU
         +db0iBRqvi+wsrWoYIwvKdlBzSp1JFeoDKXEQuU0QpvrWXO/e5SG1uvkcSr2N2b5AYTH
         I7P+DAuZqmp2Wrz5XTDLY7VMPNEPvFLUTGVMJSqNADy4IkU0XyXn1iwV7ofsalXB59Nm
         vmwIr0ubzwKh5P0jQycGstIyq7BLK2Po+6pRv8hSrlAKv47LQTkcY/l1YyGrJ7oBnP/8
         henMBoNx7qYhMwr3XuX427ajqFXVTn61cN3ZJDwQm2G1VYNiEHNiptQwK81xM5rwUVp8
         cuaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=AhWacjY/dLrN9hQF8Btv79MhsC2dvb3TY8FbXsWaA6E=;
        fh=Unsx+ClA3KEKv1SfP1LdYvHaJZ3ckdFqLWyfYn8r/iE=;
        b=Ei7A00t9pW5KDnVEaNXrX86vjTi1+yBxB8f9/2yjgI2qMkEFKWjGg8OoT3mIqerh2s
         Swl2qKCoBacvMiqD7rgdcIjO9b9mTEgDNCvuO0OQfXLBF5aK9QQXnK0mrSlFmbhq0H//
         JkLDBSlfBz6ynOdv6qY4s+6tM9B8REUna73Sud2APBT5/HoOU66urrMoF+RtJJwOTIAh
         LWiIFPzPv1AB7yZ9jtLz8+3atVvVfn3yIGg91G8xoBbrI4da29ZZwGMAmASwrviuyziz
         /lfKeHJ4Fdg3m0eK5i8ReDZck7O17f3Xwtf34B7qBNrGxzbWq3H9oktoZWTNRJ2XPSLt
         CRWw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798745889; x=1799350689; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AhWacjY/dLrN9hQF8Btv79MhsC2dvb3TY8FbXsWaA6E=;
        b=JhX7EGbVh9djI6P0xO41btIXCVSI5H7GXsfsPxB5hpLg3HiDl4TRmYFQtf88zD+iNX
         536RYfE6X6L/XVqWGJ0yiGP4U3FzxwIRon5p62xiYoXRxO7nD1NElg4U4d9+YoLusX3C
         IWrczBl3cUyVyVkg75s/b1Ea3+PPcz7Vk9npYh4IaFNX3awO4B1pfqM5Ki5cOSFrRUte
         0VDgfiINgCF5ayUUyj2LxOTrsIMpyns0jXAjk89OyR2HIijhl4G6VLSeeivGkyowOG57
         TfjiDHhPVf6zef7tIyXgUS36HhUsGeR75xdPoyDlzuTqPnMM8fOAWTuETWUy9sGLdMJs
         C5wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798745889; x=1799350689;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AhWacjY/dLrN9hQF8Btv79MhsC2dvb3TY8FbXsWaA6E=;
        b=Z4twUtYvYGv1/BS0Fh/7JrTeSaMDbrvZWhYlM9/703D3gKOwdUqj0zOoLV3u3o5fTy
         H1645qTmwlTvr7qoELECcDtAjZy8HabizthwFb0EbQo9gh98Eu5ZYDh9yh9Wp5aaZaeI
         xJ0gjDOpAncGrNxTThADAfNCCmQp/lcVOKtOpfrwz+XPsglGEKT67BxAeNOl1Gc7E8Ye
         hnApOZ+TYHgLiPgrsAwN2kaCEO9BKOd2Y6XC8KIf2FXoHHGwqZh4leEUaPqEcV3Hppe2
         7+Wmv8jrRtvM4wLeniFJscfGRW6fv2emWn+vgCQix0Lmvx11z2435otWrcjW88OUMDzk
         cAuA==
X-Forwarded-Encrypted: i=1; AL+hErFSh2ZRLPh66B+OIV60QcdFf948piwuxZJQOrrrBpN4oDh+MagmwOCc88oNvXYoGvze4ZFZZS0GV5g2IQt7Aw==@lists.infradead.org
X-Gm-Message-State: AB4q+uExVgx/DOPnLmpjs36gElM9NrL95K2rxKe7fiU6ep8mVPn04QVr
	ARioJNB7nl8nAIyi65aV/QgWqVAPr96FInIA/EmGj8pIGmIY2zHM6KUcrbfgGAhLBbLaAqyIKls
	HxtOikmI5QfYsN2Alu5TIyG8YhnRmNxubhlDx/ZE=
X-Gm-Gg: AZFdTZfoAe3PWq1iZd9NFYtjlemknIhaxkgeN/yjaQUMyRI1lPxmW0izJtwbfX7X4dr
	js68SoI5VlfMc8EUn+VB99ImNWJy4TP+PdW+ZxlaMpM2rIWhqoI3d0rEd/SmfcyfgUa5504lJ95
	4Yy1tqwF4VANp8jEDnoFElzGgyLQsgF+tF1tVaw3ei3fXhorvF7OAGopwziukf99IbG1d/hnSXI
	YmGeZ4G8KVpT4aGCnk6c4lpT6WpPvAx9xpGlBwxlD9sPAN7fziSNbhCEq4n8i08/R19MNEuDFCj
	MMKO0zQcDnjHUGsxkliiualtg3v0mrH7j9VLuGh9/5E3oi17bIDDhc5KSOGxulXuDcxHFmAhhfh
	GJvrPqkWJBfg1elKb244+qEZSFBUXNv+QmCEX/wLi6SnzvVh/Ps2N61vDWY7+smQPvDrSK7bbY3
	nre8Blbnk8/WL9cdIlqrah4hfQAWHyP/PNphY0kUHn
X-Received: by 2002:a05:7300:2d06:b0:375:ed63:5f12 with SMTP id
 5a478bee46e88-38b277ec329mr45168612eec.22.1798745888580; Thu, 31 Dec 2026
 11:38:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261231080504.1061191-1-MeiChia.Chiu@mediatek.com>
 <CALSZ6VZEdF5yu6swRwCihDUeTWnVPbo-eiFkGDZtPJvfxEK9oA@mail.gmail.com> <CAEQ_PoyvkT7qxAFHje2sq7iwe0b3o5+q2Qyn=NGvZ5jroKkJvQ@mail.gmail.com>
In-Reply-To: <CAEQ_PoyvkT7qxAFHje2sq7iwe0b3o5+q2Qyn=NGvZ5jroKkJvQ@mail.gmail.com>
From: Petr Wozniak <petr.wozniak@gmail.com>
Date: Thu, 31 Dec 2026 20:37:57 +0100
X-Gm-Features: Aa3M54rAUHUeC-gf6RxeCS6duZVVDaGb0_UMJvoiwhePWac7pVbRbjoUKl_8HLw
Message-ID: <CALSZ6VY4nhMT1tkOxsX5xF+XqshcA1hDyPVRfMf_S2oPgKMsNQ@mail.gmail.com>
Subject: Re: [PATCH mt76 0/3] wifi: mt76: fix the per-band LEDs of mt7996
To: Christoph Krapp <achterin@gmail.com>
Cc: MeiChia.Chiu@mediatek.com, nbd@nbd.name, lorenzo@kernel.org, 
	ryder.lee@mediatek.com, shayne.chen@mediatek.com, sean.wang@mediatek.com, 
	evelyn.tsai@mediatek.com, money.wang@mediatek.com, 
	linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_113809_866320_47C072C7 
X-CRM114-Status: GOOD (  11.77  )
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Christoph, hi MeiChia,

Christoph, thank you for picking this up and for keeping my patch in the
series.

My reply from this morning was rejected by the lists because it was HTML,
so here it is again in short, now with the test results.

Christoph is right about the mistakes in my original patches: the wrong
trigger for the second band of DBDC devices, the LEDs of the additional
bands that were never unregistered, and the LED of a stopped band that
stays lit. I have read all three patches of this series and have no
objections.

I tested the series on a BPI-R4 with a BE14 card (MT7996, 2.4, 5 and
6 GHz on one wiphy), backported to the mt76 version we use:

- All three LEDs are registered.
- With a separate AP on each band, stopping 2.4, 5 or 6 GHz turns off only
  the LED of that band, and starting it again turns the LED back on. I
  read this from the LED registers. For 6 GHz I also checked the LEDs on
  the card.
- With the old patches, the LED of the stopped band stayed on.

One case is not covered: with an AP MLD configured on all three bands,
the 6 GHz LED stays on when 6 GHz is disabled. From reading the code,
mt7996_add_interface() starts every band in the radio_mask of the
interface, so MT76_STATE_RUNNING stays set for that band.

I did not test unloading the driver or the blinking under traffic.

Best regards,
Petr

