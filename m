Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 501EA606A329
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 11:48:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c0lTQwDP;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=rvLoR6tw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=v1v13IMuvVabMRfqQiK3JOzj2T8fJyv58erkfeYNIs8=; b=c0lTQwDPMdwG6b
	O4BB8GA5r1GoTN/oKy8C5OCg3i44UyokwC0Kqr93p8fOvo7JGI/TQHfLGv7U0/GTAdQc+0qbxYgB9
	A8UKhq32qCowNU8imzdIoGAGzZrEqCztZ6bfzC3uwEFiGOHa6oXBjLIdjQ/BmWmfTlfxPpuWN1AT+
	zi6tbd79IxQq9Ahy1gSIDIwlanzQcVZWxJMpyPCUjVmOtUXyNMtyLN/87SUyWMIOLmiWVxwjcVOyN
	uhyaNy1/ASnV3OH1A3t9qnED+DpkbDcI7e83zt41mUxdRE1XnWteJ4MCyTAO6HfEswru5VZrHAEt5
	Iuxal6icyCZiyVQBWRPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Xa-00000007QGA-029r;
	Mon, 14 Dec 2026 11:48:26 +0000
Received: from mail-106119.protonmail.ch ([79.135.106.119])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4XW-00000007QEZ-1j2T
	for linux-mediatek@lists.infradead.org;
	Mon, 14 Dec 2026 11:48:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797248899; x=1797508099;
	bh=v1v13IMuvVabMRfqQiK3JOzj2T8fJyv58erkfeYNIs8=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=rvLoR6tw+gRYCZM7qFAAKzNoyKk57iWcA9Mn3aZPmd/ipYmwwOJ3eUt8XCtpUcOUu
	 tfWK5H8RvdAZ24E8XgA6NFK/DYCKxyQq0bSoLNAwvdTmHp3iF1LxES2S9ahJ5/Xknn
	 OR5VLnovQuhjkS300WQ2gcqmee4VOxdX3YG6ZUVIMSt4tFQx+M/DckoCqeQiUvcarB
	 u4CMnDraoQWMFLHrSIPnXqJVtO53YSuRs599v/9SdsU7EtWCEzFq238FLlcHD2EJbj
	 mrqGso/ZIr7Y9bZaFVyfu+BNMSfK7ATdtEBL7P58eileczNRqWmUSIIYp+RAPiPfRS
	 lVPvpiMtrNQ7Q==
Date: Mon, 14 Dec 2026 11:48:14 +0000
To: venkat.yadlapati@yahoo.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Andrew-CT Chen <andrew-ct.chen@mediatek.com>, Lala Lin <lala.lin@mediatek.com>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: nvmem: mediatek,efuse: Add MT6983
Message-ID: <j6VuA9Htk1IZ5_OsG1Iuy0K0rIW8L98paHtU1IWs3Ph5sLIHkAxeqR9oo0gzNwJ6H5QiG6tsZ_Ofj3_KodMd9t0NLh6w3tOqW39pLnzQ7QA=@protonmail.com>
In-Reply-To: <20261213-aries-efuse-v1-1-7e602b459359@yahoo.com>
References: <20261213-aries-efuse-v1-1-7e602b459359@yahoo.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: a0fd6d4c72b694a68aab29737faa06a8c92be616
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_034822_604158_00469045 
X-CRM114-Status: UNSURE (   5.02  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.5 (--)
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Sunday, December 13th, 2026 at 10:33 AM, Venkat Yadlapati via B4 Relay <=
devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:

> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
>=20
> The MT6983 (Dimensity 9000) eFuse is compatible with the generic
> MediaTek one.

Correct me if I'm wrong, but I'm pretty sure mt6983 has speedbins for
both CPU and GPU. In this case, fallback compatible should be mt8186.

Best regards,
Roman

