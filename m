Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B95660A262D
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UsHHqIl/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzbcGQSJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=IOgU2mGFqaHR0om41d+TxQ7qLP46F0E/0cC+BkkkU10=; b=UsHHqIl/q1hm+kAGpxmT4ZiDgv
	5TQSfuBqxK1fx7v2xQHRHfKUAKl6ztUU+82zArLwkxBGMFjgqv/J8i0YxiTMr4+/bjpFdaDXPCzFz
	vl6S3MdNCZvK1IPfITTbxOEly1Jm7bmrIW0p9QymxJXfh9CdlHFVvEz+c8luSxMNxEqY6JY6C9dwQ
	jJ7kyEFQYjXHWHbcT0JuwuDWcSrZKs2OiMkMFula5M9vb1hplhVgkvYRSMI+OF/saNQKd35EPhS8A
	Y4GoV0BLTU7krDt+x6VrB+zv4U15OgeZOmYeVODnlAvvCxQU+vOMoV8uVO9HVuS1T9PNkDgT5caU3
	lzIs8Esg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf1I-000000049jW-24Op;
	Sun, 13 Dec 2026 08:33:24 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf16-000000049MG-3UYm;
	Sun, 13 Dec 2026 08:33:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2F2E944F64;
	Sun, 13 Dec 2026 08:33:12 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150792;
	b=02nZH3IzPlulug0VCk7Uw2Gw3D1/l7dCYPCgUPYt9S+0LeHx3WD0lD3AgPMuN4VA+hoN
	 6b31iOrW7rLqk/zIzKJ75Ttxl6WVIBxQD4fzdJXt3mwmkWgvmROyvvaUQ1ZqTLdeMwndo
	 YdBvdSD1HgieUHiqSuFy+rTGqAn/GRKn8sNtPX68Qrb+w0j3A2qGmrlnPadi3eXX9jThA
	 8IptBmHw55InwqUWueTFBiIOwZYwkaQyH90NG+cbeF3wuZAcqREWASK09nO5fgYWvlN9b
	 /MKa8K7ZPcWUL1pKOR0oqHUqwv5o20knqt3MCX5L90kO7wJNUMFi5fhyeI9bNtaAI7A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150792;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=IOgU2mGFqaHR0om41d+TxQ7qLP46F0E/0cC+BkkkU10=;
	b=WKih2mfQQKj1XncnTGey9efV9l5GywZFFNffVbHy7KT76JEOJ3FSZzWdO/ttKxk5yULD
	 i3bbkayhN+VzWIF7Rambj+30ez66RzQeGtIs0E5+z4fFBFEhqQZEEZfW+Frjr9derBj0P
	 SPV+WyjN5c2JjeYFV3bZdzRgr+4a8BF/8Pcac/a3kxliFMOpg3p4jVx6kqt5FkUrJVWcb
	 QVIJp1tYOAREoXMtwhcSqVe5C9TIlbTO3yR7Z+BRMPUOOONTAq+SB1m/nD+trWqSWEqWo
	 7OMfMOeuSaIXTZHQoRp5Pu1sgc5KXPxewrUBpdY9YlshPWGcbTyFxG4HV0/7gDo9U+A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E635B1F01573;
	Sun, 13 Dec 2026 08:33:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150792;
	bh=IOgU2mGFqaHR0om41d+TxQ7qLP46F0E/0cC+BkkkU10=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=bzbcGQSJ2igwiI4ItGZkSkyW1P/ObUMHFQ9kHdT80AxTqsh6odZx7T+UR0Sq/6B3v
	 p8XBue3uUi0d1lemKM21kaqUEPdpCuHOSeVcIA+BRx3ddo1oJXMynqdvkTopVR6BYs
	 Zs05R2+Qj0IKUvxIAKyVGhv+uMea7Ho/iUuWvnjJiZvFgYjW6sgwosR31oapXWt1Lj
	 3IXMceMSqhMaua8sW1G8YwyLfq/R3culU4TiP7zNpZ7vR9Yc8/VO08tGDyougdgzns
	 hLNUb9YqioiS1tTyU8fSLw0UCUkYpJK2PGoQzYHf/DXaeDAJtdIeCm2MhVColBKMao
	 Ty4b/e4l6kKFA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 691A953245;
	Sun, 13 Dec 2026 08:33:10 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Subject: [PATCH 0/2] media: mediatek: vcodec: Encoder fixes
Date: Sun, 13 Dec 2026 14:03:09 +0530
Message-Id: <20261213-aries-vcodec-fixes-v1-0-912e71c0e397@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqAIBAG0KvErBNSwUVXiRY6TjUtKrQikO7eV
 MvH91MgU2LK0FYFEp2ceV0Euq4AJ7+MpDiKwTTGaaOt8m9dnbhGQjXwJQhuCGTRRu8syHBL9AW
 y6/rf+Qgz4f4+wX0/2us3B3YAAAA=
X-Change-ID: 20261213-aries-vcodec-fixes-b6fbe3c3da63
To: Tiffany Lin <tiffany.lin@mediatek.com>, 
 Andrew-CT Chen <andrew-ct.chen@mediatek.com>, 
 Yunfei Dong <yunfei.dong@mediatek.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Alexandre Courbot <acourbot@chromium.org>
Cc: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, 
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150789; l=1079;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=sgDXqbab+DR2Mrd+G0XAxzbr17ksR0zHOpc6upbWF7U=;
 b=XSJezSg0QcGqNAnf5EpAR2ntUJFo66z5jEiD0usTmKxCMiyeSrUUyR1dKjKy2zlAdBXP+jA/9
 gJkaGf5+JVGCSV1pfgXPur3Kjf7NV2H9CyTih4iGyX1qSBVD7aWp9gG
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: venkat.yadlapati@yahoo.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_MSGID_YAHOO,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two encoder fixes found while adding the MT6983 VCP encoder: the default
frame rate is inverted, and the first job after the H.264 header skips
the parameter changes of its buffer, and is queued even when the header
fails.

The second patch also changes the behaviour of the MT81xx encoders. I
could only test it on MT6983 (OnePlus Pad), so testing on a Chromebook
would be welcome.

I used an LLM-based coding assistant to help write and split these
patches. I reviewed every change and tested them on the OnePlus Pad.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
Venkat Yadlapati (2):
      media: mediatek: vcodec: Fix the default encoder frame rate
      media: mediatek: vcodec: Fix the first job after the H.264 header

 .../media/platform/mediatek/vcodec/encoder/mtk_vcodec_enc.c  | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-vcodec-fixes-b6fbe3c3da63

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>



