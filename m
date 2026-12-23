Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C65606A333
	for <linux-mediatek@archiver.kernel.org>; Wed, 23 Dec 2026 16:31:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FB5Pe4+j;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XmWiIMwc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=BoUUgWIUU5tows6pKPYUlOWqW+9GCjU5YrBEibgWZxc=; b=FB5Pe4+jGoQenR7ZGkC0aoZJcz
	xU8wVvmqGM5DahOl+pHJ7V2Zi2lHQrLGF3o8fRuscWkAY+UXOrHxvOHLhaEUT9DY8DDMi3+kwtqpU
	hmMNTH9Pp6jDPqEHrrsjuOovtWvghd3dhWxYciDgkj5InTVtiTOB+yj1g9VktRlpbkh+KSwrcIN3n
	E4yBJ3Z56c95AdEewrJwu+w+rz2HIp+44JLglYwfhOim8RYzD3moHbNLz3OH5ug6/EtfSk545BRR4
	9z1lJGyLHrK0eitGiMYaQhIM7Xqnk1Qjz/2ImXqM3tq4RMgpnhPSGTvcLT73vAYCUUVfAG9YCktBV
	pC0WbIcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPFB-0000000DoEV-1Jfl;
	Wed, 23 Dec 2026 16:31:13 +0000
Received: from mail-oo1-xc32.google.com ([2607:f8b0:4864:20::c32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPF2-0000000Do9x-2Q3c
	for linux-mediatek@lists.infradead.org;
	Wed, 23 Dec 2026 16:31:05 +0000
Received: by mail-oo1-xc32.google.com with SMTP id 006d021491bc7-702fd86d674so1996298eaf.2
        for <linux-mediatek@lists.infradead.org>; Wed, 23 Dec 2026 08:31:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798043463; x=1798648263; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BoUUgWIUU5tows6pKPYUlOWqW+9GCjU5YrBEibgWZxc=;
        b=XmWiIMwcBOVazLWRNMkgzbRpqJpBLuC8QE2AyfqZVv+a+uPER1a1mclERhdeH6LYeL
         oSu15xHnjF4MnQC/rqu0OXbhuPgYHlYgSiDqyEzstBZy18PSeu5m7uJn9+oXErmOPhsl
         z5g4SjZlDCBuOcuaQ0uyilz95a/vFUemVK3A8hMakQ1VeFg719UyYL9xIXDKNc1f9h+9
         fc3KOTySZ3R+BjaMuPzvnzEGmWAMXEwzByLJtOcG26UDKhr65zLoAIbepgFtIL7eFiIs
         Fi4ZmWr8cErHIOfr/3IEC27nGgs73kdoCa/aW/9eS1Z4pbnTmXjxru/cFpWNtmRrmeFq
         qGRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798043463; x=1798648263;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BoUUgWIUU5tows6pKPYUlOWqW+9GCjU5YrBEibgWZxc=;
        b=oBiLEZba2PlpmhocOV/5ERaSUHAght288qKNz4E1vbDDYP/n5TV88fss5fNfAT/WsO
         0yzeaIHmly314zd8XYmcEgx1w5Cr2qQ1GGziKU8/tXXCzdz84MaYonhWLp2loMfavQwc
         lveqV1rFtST0yNgMzhgI+mQtVsRz3U+4c3ARmbhQkKoEDQgaorBbP7IjAxgVFE8fpnYA
         ITdBtcArT+fzLfw6aXHZinjvlHFnhImB94NTTaSAJJTsUvqWrVnztk3sB4trFLNtvfDv
         pbK59uCTByuk6CG7LDMgdysLwcho3pzzHByQ1aVkkpZcPGYYrzCHLWuoiecei8xY7i9d
         b9uA==
X-Forwarded-Encrypted: i=1; AL+hErH1ArASKksbJ1hkQC+A0Yvu/MALbVRtAZf7UtVi+VWgKVRSu5qMZXMRcyVVfuL9HNly4iqZEoazD19mI1g6oA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEvKr1sqD2SGMtxgvz6JNnHjG7y4+02sAAD1eO1f5+Dg2WhsdD+
	d9/R0kcoXzeyfW1RFnj+BrUfxEGrCxt9OWYss4LdbGCnwHDas2HzLpfT
X-Gm-Gg: AZFdTZdxATkDpmAyDRMgyyUyRzXV1FEEojxpteLWPeQxUM004R2bgheynr1UcE7+1jR
	cJQ7v1z4KLfA9E5W5dqF9P7J8dZ9taJQst3IEDTpeqkgcloiT5TZEVvchM/+Q7UqZ8w6ynPxLh0
	ZhboCx3ZTRiEGz+QEOChs6rzd17R20Fk8YHrYucHV0k0h7ii41+j2eyg4vZejRvTTQlX5rmm2y1
	aQPqay+/9POTTfEWZhMhi8vp2cme6q5OebOCMpCI5djj+pDWUDpVjpO7ODTCt1jdWy1ivsPhJfV
	xB5wcnlbzD7alUC21HNxfG4q6xkOMuTvmVl824uEg08ruPbiKZC7gqrHBR1XyPutptwlBeHXThy
	svXdv7KfA8vHiJAn9Vttxu2LgfvLOcic35QzRV+KOk+FCC9rKjer8fEfcYW6QaNIocrbc5aV1d8
	edBJRh+NqC2200Wh6cEw5CnKpGFjmjXY0U3/SOUCXJvSVqfKwZLxkn2LlI3lPl3luZO3RDVZyxR
	sDJ2dbWrf3hlf6r0DY753l6GClB2cjp8GQjuJwDUXq3cRJys+a4Ui7jk0fcsacyjvszRyBIdrMJ
	cX88erjyyVMDq0DUBHbc1bGDktgsB9SqwbAr/vZi7erk9zg2IeDHfB57jlv/73pldGJ54DG2FyC
	QRT4Cwi265aGr3iyb+eCttMImAJIdEq/1x7z7WiE=
X-Received: by 2002:a4a:e90e:0:b0:71b:436b:6f91 with SMTP id 006d021491bc7-73ac4d773b3mr4770461eaf.40.1798043463483;
        Wed, 23 Dec 2026 08:31:03 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e60e175bbsm10529218eaf.2.2026.12.23.08.31.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:31:03 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Sean Wang <sean.wang@mediatek.com>
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH] Bluetooth: btmtksdio: Don't abort WMT command wait on signals
Date: Wed, 23 Dec 2026 16:30:59 +0000
Message-ID: <20261223163059.3461166-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_083104_731709_CBCF227A 
X-CRM114-Status: GOOD (  13.11  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mtk_hci_wmt_sync() waits for the answer to a WMT command with
TASK_INTERRUPTIBLE. It runs in the task that calls the HCIDEVUP and
HCIDEVDOWN ioctls, so a pending signal ends the wait at once and the
command is abandoned. On shutdown the driver then closes the device
without waiting for the answer to the function-off command.

Wait with TASK_UNINTERRUPTIBLE instead, as btmtk.c has done since
commit 099799fa9b76 ("Bluetooth: btmtk: Fix wait_on_bit_timeout
interruption during shutdown"). HCI_INIT_TIMEOUT still bounds the wait.

This was found with a static analysis script. The hit was then checked
by an AI code review agent, and I confirmed it by reading the code.

Tested in QEMU with a test module in place of the SDIO transport that
answers WMT commands after 500 ms: 5 HCIDEVDOWN calls that received a
signal all gave up the function-off command without this patch, and all
waited for its answer with it.

Fixes: 9aebfd4a2200 ("Bluetooth: mediatek: add support for MediaTek MT7663S and MT7668S SDIO devices")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/bluetooth/btmtksdio.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

The fix, this changelog and the test code were drafted with an AI coding
assistant; I reviewed the analysis and the change before sending.

An HCIDEVUP that receives a signal still fails with -EINTR after this
patch, in the next __hci_cmd_sync() of the setup. That is outside this
driver and not changed here.

diff --git a/drivers/bluetooth/btmtksdio.c b/drivers/bluetooth/btmtksdio.c
index f63a05f6c6c6..e4d73dba7c08 100644
--- a/drivers/bluetooth/btmtksdio.c
+++ b/drivers/bluetooth/btmtksdio.c
@@ -202,12 +202,7 @@ static int mtk_hci_wmt_sync(struct hci_dev *hdev,
 	 * WMT command.
 	 */
 	err = wait_on_bit_timeout(&bdev->tx_state, BTMTKSDIO_TX_WAIT_VND_EVT,
-				  TASK_INTERRUPTIBLE, HCI_INIT_TIMEOUT);
-	if (err == -EINTR) {
-		bt_dev_err(hdev, "Execution of wmt command interrupted");
-		clear_bit(BTMTKSDIO_TX_WAIT_VND_EVT, &bdev->tx_state);
-		goto err_free_wc;
-	}
+				  TASK_UNINTERRUPTIBLE, HCI_INIT_TIMEOUT);
 
 	if (err) {
 		bt_dev_err(hdev, "Execution of wmt command timed out");

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0


